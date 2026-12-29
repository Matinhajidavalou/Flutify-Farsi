import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../services/auth/catalog_diagnostics.dart';
import '../../../../services/auth/playplay_desktop_auth_service.dart';
import '../../../../services/spotify_api_service.dart';
import '../../../../services/storage/auth_session_store.dart';

/// Shows request identities when the session and API services are available.
class DesktopDiagnosticsTile extends StatefulWidget {
  const DesktopDiagnosticsTile({super.key});

  @override
  State<DesktopDiagnosticsTile> createState() => _DesktopDiagnosticsTileState();
}

class _DesktopDiagnosticsTileState extends State<DesktopDiagnosticsTile> {
  bool _pending = false;
  bool _failed = false;

  Future<void> _probe(SpotifyApiService api) async {
    setState(() {
      _pending = true;
      _failed = false;
    });
    try {
      await api.checkPlaylistAccess();
    } catch (_) {
      _failed = true;
    } finally {
      if (mounted) setState(() => _pending = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final auth = context.read<PlayPlayDesktopAuthService?>();
    final api = context.read<SpotifyApiService?>();
    final store = context.read<AuthSessionStore?>();
    if (auth == null || api == null || store == null) {
      return const SizedBox.shrink();
    }
    final language = Localizations.localeOf(context).languageCode;
    String localized(String zh, String en, String fa) => switch (language) {
      'zh' => zh,
      'fa' => fa,
      _ => en,
    };
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final trace = api.diagnostics;
    return ListenableBuilder(
      listenable: Listenable.merge([trace.changes, store.sessionInvalidated]),
      builder: (context, _) {
        final now = DateTime.now().millisecondsSinceEpoch;
        String expiry(String value, int until) {
          if (value.isEmpty) return localized('未获取', 'Missing', 'دریافت نشده');
          if (until <= now) return localized('待刷新', 'Expired', 'منقضی شده');
          return localized('有效期内', 'Unexpired', 'معتبر');
        }

        Widget row(
          String name,
          String value, {
          bool highlight = false,
        }) => Padding(
          padding: const EdgeInsets.symmetric(vertical: 4),
          child: Row(
            children: [
              Expanded(child: Text(name, style: theme.textTheme.bodyMedium)),
              const SizedBox(width: 8),
              Flexible(
                child: Text(
                  value,
                  textAlign: TextAlign.end,
                  style: theme.textTheme.labelLarge?.copyWith(
                    color: highlight ? colors.primary : colors.onSurfaceVariant,
                  ),
                ),
              ),
            ],
          ),
        );
        Widget result(String label, CatalogRequest kind) {
          final last = trace.last(kind);
          if (last == null) return row(label, '—');
          final channel = switch (last.identity) {
            CatalogIdentity.desktop => 'Desktop',
            CatalogIdentity.web => 'Web',
            CatalogIdentity.unverified => localized(
              '未核实',
              'Unverified',
              'تأییدنشده',
            ),
          };
          final code = last.status == null
              ? localized('请求失败', 'Failed', 'ناموفق')
              : 'HTTP ${last.status}';
          final time = last.time.toIso8601String().substring(11, 19);
          return row(
            label,
            '$channel · $code · $time',
            highlight:
                last.identity == CatalogIdentity.desktop && last.status == 200,
          );
        }

        final grant = auth.hasWebGrant;
        return ExpansionTile(
          onExpansionChanged: (expanded) {
            if (expanded) setState(() {});
          },
          leading: const Icon(Icons.fact_check_outlined),
          title: Text(
            localized(
              'Desktop API 诊断',
              'Desktop API diagnostics',
              'عیب‌یابی رابط دسکتاپ',
            ),
          ),
          subtitle: Text(
            auth.useForApi
                ? localized(
                    'Desktop · 已核对当前账号',
                    'Desktop · Account verified',
                    'دسکتاپ · حساب تأیید شد',
                  )
                : (auth.hasWebSession
                      ? 'Web'
                      : localized('未登录', 'Signed out', 'خارج از حساب')),
          ),
          childrenPadding: const EdgeInsets.fromLTRB(16, 0, 16, 14),
          expandedCrossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            row(
              localized('Web 登录', 'Web session', 'نشست وب'),
              auth.hasWebSession
                  ? localized('已登录', 'Signed in', 'وارد شده‌اید')
                  : localized('未登录', 'Signed out', 'خارج از حساب'),
            ),
            row(
              'Desktop OAuth',
              grant
                  ? localized(
                      '已授权 · 账号一致',
                      'Authorized · Account matched',
                      'مجاز · حساب مطابقت دارد',
                    )
                  : localized('未验证', 'Not verified', 'تأیید نشده'),
              highlight: grant,
            ),
            if (grant) ...[
              row(
                language == 'fa' ? 'توکن دسترسی' : 'Access token',
                expiry(store.playPlayAccessToken, store.playPlayAccessExpiry),
              ),
              row(
                language == 'fa' ? 'توکن برنامه' : 'Client token',
                expiry(
                  store.playPlayClientToken,
                  store.playPlayClientTokenExpiry,
                ),
              ),
            ],
            const Divider(height: 20),
            result(
              localized('最近歌单请求', 'Last playlist', 'آخرین فهرست پخش'),
              CatalogRequest.playlist,
            ),
            result(
              localized('最近搜索请求', 'Last search', 'آخرین جست‌وجو'),
              CatalogRequest.search,
            ),
            result(
              localized('最近歌词请求', 'Last lyrics', 'آخرین متن آهنگ'),
              CatalogRequest.lyrics,
            ),
            const SizedBox(height: 10),
            Text(
              localized(
                '仅显示本次会话中可核实的 HTTP 请求。缓存命中和 Rust 直连查询不更新记录。',
                'Only observed HTTP requests in this session are shown. Cache hits and direct Rust queries leave the record unchanged.',
                'فقط درخواست‌های HTTP مشاهده‌شده در این نشست نمایش داده می‌شوند. استفاده از حافظهٔ موقت و درخواست‌های مستقیم Rust این گزارش را تغییر نمی‌دهند.',
              ),
              style: theme.textTheme.bodySmall?.copyWith(
                color: colors.onSurfaceVariant,
              ),
            ),
            const SizedBox(height: 10),
            OutlinedButton.icon(
              onPressed:
                  _pending || !auth.hasWebSession || store.username.isEmpty
                  ? null
                  : () => _probe(api),
              icon: const Icon(Icons.sync_rounded, size: 18),
              label: Text(
                _pending
                    ? localized('检查中…', 'Checking…', 'در حال بررسی…')
                    : localized(
                        '检查歌单接口（只读）',
                        'Check playlist access (read only)',
                        'بررسی دسترسی به فهرست پخش (فقط خواندن)',
                      ),
              ),
            ),
            if (_failed)
              Text(
                localized(
                  '此次检查未完成，请核对上方时间和登录状态。',
                  'Check failed. Verify the timestamp and sign-in status.',
                  'بررسی ناموفق بود. زمان و وضعیت ورود را بررسی کنید.',
                ),
                style: theme.textTheme.bodySmall?.copyWith(color: colors.error),
              ),
          ],
        );
      },
    );
  }
}
