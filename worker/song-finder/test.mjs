import test from 'node:test'
import assert from 'node:assert/strict'
import {handle} from './index.mjs'
const limit = {limit:async()=>({success:true})}
const env = {ACR_HOST:'identify-eu-west-1.acrcloud.com',ACR_ACCESS_KEY:'test',ACR_ACCESS_SECRET:'example',REQUESTS:limit,TOTAL:limit}
const request = () => {
  const clip=Buffer.alloc(256044)
  clip.write('RIFF0000WAVE')
  return new Request('https://finder.test/listen',{method:'POST',body:clip,headers:{'content-length':'256044'}})
}
test('return exact Spotify metadata, no secrets',async()=>{
  const res=await handle(request(),env, async(url,{body})=>{
    assert.equal(url,'https://identify-eu-west-1.acrcloud.com/v1/identify')
    assert.equal(body.get('sample').size,256044)
    assert.equal(body.get('signature_version'),'1')
    assert.ok(body.get('signature'))
    assert.equal(body.has('access_secret'),false)
    return Response.json({status:{code:0},metadata:{music:[{title:'Example',artists:[{name:'Test'}],external_metadata:{spotify:{track:{id:'a'.repeat(22)}}}}]}})
  })
  assert.deepEqual(await res.json(),{matches:[{title:'Example',artist:'Test',id:'a'.repeat(22)}]})
})
test('unrecognized clip returns no candidates',async()=>{
  const res=await handle(request(),env,async()=>Response.json({status:{code:1001}}))
  assert.deepEqual(await res.json(),{matches:[]})
})
test('reject malformed input, missing secrets, unexpected hosts and excess requests',async()=>{
  assert.equal((await handle(new Request('https://finder.test/listen',{method:'POST'}),env)).status,400)
  assert.equal((await handle(request(),{})).status,503)
  assert.equal((await handle(request(),{...env,ACR_HOST:'example.org'})).status,503)
  assert.equal((await handle(request(),{...env,REQUESTS:{limit:async()=>({success:false})}})).status,429)
})
