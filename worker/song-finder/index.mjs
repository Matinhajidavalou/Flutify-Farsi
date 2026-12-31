// Only return public song metadata. Never log credentials or audio.
function response(status, matches = []) {
  return Response.json({matches}, {status, headers: {'Cache-Control': 'no-store'}})
}

function normalize(row) {
  const title = row?.title
  if (typeof title !== 'string' || !title.trim()) return null
  const artist = (row.artists ?? []).map(a => a.name).filter(Boolean).join(', ')
  const id = row.external_metadata?.spotify?.track?.id
  return {
    title: title.trim().slice(0,160), artist: artist.slice(0,160),
    id: typeof id === 'string' && /^[a-zA-Z0-9]{22}$/.test(id) ? id : null
  }
}

// ACRCloud identification API v1 requires an HMAC-SHA1 request signature.
async function formFor(env, bytes) {
  const timestamp = String(Math.floor(Date.now() / 1000))
  const payload = ['POST', '/v1/identify', env.ACR_ACCESS_KEY, 'audio', '1', timestamp].join('\n')
  const encoder = new TextEncoder()
  const key = await crypto.subtle.importKey('raw', encoder.encode(env.ACR_ACCESS_SECRET),
    {name:'HMAC', hash:'SHA-1'}, false, ['sign'])
  const mac = await crypto.subtle.sign('HMAC', key, encoder.encode(payload))
  const body = new FormData()
  body.set('access_key', env.ACR_ACCESS_KEY)
  body.set('timestamp', timestamp)
  body.set('data_type', 'audio')
  body.set('signature_version','1')
  body.set('signature', btoa(String.fromCharCode(...new Uint8Array(mac))))
  body.set('sample_bytes', String(bytes.byteLength))
  body.set('sample', new Blob([bytes], {type:'audio/wav'}), 'clip.wav')
  return body
}

export async function handle(request, env, send = fetch) {
  const path = new URL(request.url).pathname
  const host = env.ACR_HOST?.trim().replace(/^https:\/\//,'').replace(/\/$/,'')
  const ready = env.ACR_ACCESS_KEY && env.ACR_ACCESS_SECRET &&
    /^identify-[a-z0-9-]+\.acrcloud\.com$/.test(host)
  if (path === '/health' && request.method === 'GET') return response(ready ? 200 : 503)
  if (request.method !== 'POST' || path !== '/listen') return response(404)
  if (!ready) return response(503)
  if (request.headers.get('content-length') !== '256044') return response(400)
  const key = request.headers.get('CF-Connecting-IP') || 'unknown'
  if (!(await env.REQUESTS.limit({key})).success) return response(429)
  const bytes = await request.arrayBuffer()
  const header = new TextDecoder().decode(bytes.slice(0,12))
  if (bytes.byteLength !== 256044 || !header.startsWith('RIFF') || !header.endsWith('WAVE')) return response(400)
  if (!(await env.TOTAL.limit({key:'all'})).success) return response(429)
  try {
    const upstream = await send('https://'+host+'/v1/identify', {
      method:'POST', body:await formFor(env,bytes), redirect:'error', signal:AbortSignal.timeout(14000)
    })
    if (upstream.status === 429) return response(429)
    if (!upstream.ok) return response(502)
    const result = await upstream.json()
    if (result.status?.code === 1001) return response(200)
    if (result.status?.code === 3003) return response(429)
    if (result.status?.code !== 0) return response(502)
    return response(200, (result.metadata?.music ?? []).map(normalize).filter(Boolean).slice(0,5))
  } catch {
    return response(502)
  }
}
export default {fetch(request,env) {return handle(request,env)}}
