// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Persian (`fa`).
class AppLocalizationsFa extends AppLocalizations {
  AppLocalizationsFa([String locale = 'fa']) : super(locale);

  @override
  String playbackRetryWaiting(int attempt, int total, int seconds) {
    return 'اتصال برقرار نیست. تلاش $attempt از $total تا $seconds ثانیهٔ دیگر';
  }

  @override
  String playbackRetryRunning(int attempt, int total) {
    return 'در حال اتصال مجدد… تلاش $attempt از $total';
  }

  @override
  String playbackRetryThrottled(int attempt, int total, int seconds) {
    return 'اسپاتیفای تعداد درخواست‌ها را محدود کرده است. تلاش $attempt از $total تا $seconds ثانیهٔ دیگر';
  }

  @override
  String get appTitle => 'Flutify';

  @override
  String get shellBack => 'بازگشت';

  @override
  String get shellForward => 'رفتن به جلو';

  @override
  String get shellHome => 'خانه';

  @override
  String get shellSearchShortcut => 'Ctrl K';

  @override
  String get shellAccountMenu => 'حساب کاربری';

  @override
  String get shellCollapseLibrary => 'جمع کردن کتابخانه';

  @override
  String get shellExpandLibrary => 'باز کردن کتابخانه';

  @override
  String get shellPlaybackStatus => 'وضعیت پخش';

  @override
  String get shellHidePanel => 'پنهان کردن';

  @override
  String get shellAboutArtist => 'دربارهٔ هنرمند';

  @override
  String shellMonthlyFollowers(String count) {
    return '$count دنبال‌کننده';
  }

  @override
  String get shellSignInTitle => 'برای دیدن کتابخانه‌تان وارد شوید';

  @override
  String get shellSignInMessage =>
      'فهرست‌های پخش، آلبوم‌ها و هنرمندان ذخیره‌شده اینجا نمایش داده می‌شوند.';

  @override
  String get shellSignIn => 'ورود';

  @override
  String get windowMinimize => 'کوچک کردن پنجره';

  @override
  String get windowMaximize => 'بزرگ کردن پنجره';

  @override
  String get windowRestore => 'بازگرداندن اندازهٔ پنجره';

  @override
  String get windowClose => 'بستن';

  @override
  String get menuPlayback => 'پخش';

  @override
  String get menuNavigate => 'پیمایش';

  @override
  String get menuEdit => 'ویرایش';

  @override
  String get menuUndo => 'واگرد';

  @override
  String get menuRedo => 'انجام دوباره';

  @override
  String get menuCut => 'برش';

  @override
  String get menuCopy => 'کپی';

  @override
  String get menuPaste => 'چسباندن';

  @override
  String get menuSelectAll => 'انتخاب همه';

  @override
  String get menuWindow => 'پنجره';

  @override
  String get menuSettings => 'تنظیمات…';

  @override
  String get commonCancel => 'لغو';

  @override
  String get commonCreate => 'ایجاد';

  @override
  String get commonDone => 'انجام شد';

  @override
  String get commonClose => 'بستن';

  @override
  String get commonClear => 'پاک کردن';

  @override
  String get commonRemove => 'حذف';

  @override
  String get commonRetry => 'تلاش دوباره';

  @override
  String get commonLoadMore => 'بارگذاری بیشتر';

  @override
  String get commonMoreOptions => 'گزینه‌های بیشتر';

  @override
  String get commonShowAll => 'نمایش همه';

  @override
  String get commonSeeMore => 'مشاهدهٔ بیشتر';

  @override
  String get commonShowLess => 'نمایش کمتر';

  @override
  String get commonSettings => 'تنظیمات';

  @override
  String get commonShare => 'اشتراک‌گذاری';

  @override
  String subtitleJoin(String first, String second) {
    return '$first • $second';
  }

  @override
  String get navHome => 'خانه';

  @override
  String get navSearch => 'جست‌وجو';

  @override
  String get navLibrary => 'کتابخانهٔ شما';

  @override
  String get typeTrack => 'آهنگ';

  @override
  String get typeArtist => 'هنرمند';

  @override
  String get typePlaylist => 'فهرست پخش';

  @override
  String get typePodcast => 'پادکست';

  @override
  String podcastEpisodeCount(int count) {
    return '$count قسمت';
  }

  @override
  String get podcastPlayed => 'پخش‌شده';

  @override
  String podcastResumeFrom(String position) {
    return 'در $position';
  }

  @override
  String get podcastEmpty => 'هنوز قسمتی منتشر نشده است';

  @override
  String get podcastLoadFailed =>
      'پادکست بارگیری نشد. اتصال اینترنت را بررسی و دوباره امتحان کنید';

  @override
  String get typeAlbum => 'آلبوم';

  @override
  String get typeSingle => 'تک‌آهنگ';

  @override
  String get typeCompilation => 'مجموعه';

  @override
  String get filterAll => 'همه';

  @override
  String get filterMusic => 'موسیقی';

  @override
  String get filterPodcasts => 'پادکست‌ها';

  @override
  String get filterSongs => 'آهنگ‌ها';

  @override
  String get filterArtists => 'هنرمندان';

  @override
  String get filterPlaylists => 'فهرست‌های پخش';

  @override
  String get filterAlbums => 'آلبوم‌ها';

  @override
  String songCount(int count) {
    return '$count آهنگ';
  }

  @override
  String songCountLoaded(int count) {
    return '$count مورد بارگیری شد';
  }

  @override
  String followerCount(String count) {
    return '$count دنبال‌کننده';
  }

  @override
  String durationHoursMinutes(int hours, int minutes) {
    return '$hours ساعت و $minutes دقیقه';
  }

  @override
  String durationMinutesSeconds(int minutes, int seconds) {
    return '$minutes دقیقه و $seconds ثانیه';
  }

  @override
  String countAndDuration(String count, String duration) {
    return '$count، $duration';
  }

  @override
  String get greetingMorning => 'صبح بخیر';

  @override
  String get greetingAfternoon => 'بعدازظهر بخیر';

  @override
  String get greetingEvening => 'عصر بخیر';

  @override
  String get likedSongs => 'آهنگ‌های پسندیده';

  @override
  String get likedSongsDescription => 'همهٔ آهنگ‌های محبوبتان در یک جا.';

  @override
  String get playlistPlayingCachedCopy =>
      'فهرست پخش به‌روز نشد. نسخهٔ ذخیره‌شده پخش می‌شود.';

  @override
  String get likeAdd => 'افزودن به آهنگ‌های پسندیده';

  @override
  String get likeRemove => 'حذف از آهنگ‌های پسندیده';

  @override
  String get libraryAdd => 'ذخیره در کتابخانه';

  @override
  String get libraryRemove => 'حذف از کتابخانه';

  @override
  String get homeLoadFailedTitle => 'پیشنهادها بارگیری نشدند';

  @override
  String get homeLoadFailedMessage =>
      'اتصال اینترنت را بررسی و دوباره امتحان کنید.';

  @override
  String get authSessionExpiredTitle => 'نشست شما منقضی شده است';

  @override
  String get authSessionExpiredMessage =>
      'اسپاتیفای این نشست را پایان داده است. ممکن است از همهٔ دستگاه‌ها خارج شده یا رمزتان را تغییر داده باشید. دوباره وارد شوید.';

  @override
  String get authSignInAgain => 'ورود دوباره';

  @override
  String get homeEmptyTitle => 'هنوز چیزی اینجا نیست';

  @override
  String get homeEmptyMessage =>
      'فیلتر دیگری را امتحان کنید یا بعداً سر بزنید.';

  @override
  String get homeClearFilter => 'پاک کردن فیلتر';

  @override
  String get homePodcastUnsupported => 'پادکست‌ها هنوز پشتیبانی نمی‌شوند';

  @override
  String get homeTypePodcast => 'پادکست';

  @override
  String get homeTypeEpisode => 'قسمت';

  @override
  String get searchHint => 'دوست دارید چه چیزی گوش کنید؟';

  @override
  String get searchRecent => 'جست‌وجوهای اخیر';

  @override
  String get searchClearAll => 'پاک کردن همه';

  @override
  String get searchBrowseAll => 'مرور همه';

  @override
  String get watchFeedDiscoverTitle => 'چیز تازه‌ای کشف کنید';

  @override
  String get watchFeedBadge => 'کشف موسیقی';

  @override
  String get watchFeedPaused => 'پخش متوقف شده است. برای ادامه ضربه بزنید';

  @override
  String get watchFeedMute => 'قطع صدا';

  @override
  String get watchFeedUnmute => 'وصل صدا';

  @override
  String watchFeedMonthlyListeners(String count) {
    return '$count شنونده در ماه';
  }

  @override
  String watchFeedEntityTooltip(String name) {
    return 'با ویدیوهای کوتاه با $name آشنا شوید';
  }

  @override
  String get searchCategoriesFailedTitle => 'دسته‌ها بارگیری نشدند';

  @override
  String get searchCategoriesFailedMessage =>
      'اتصال اینترنت را بررسی و دوباره امتحان کنید.';

  @override
  String get searchFailedTitle => 'نتایج جست‌وجو بارگیری نشدند';

  @override
  String get searchFailedMessage =>
      'اتصال اینترنت را بررسی و دوباره امتحان کنید. نتایج قبلی همین‌جا می‌مانند.';

  @override
  String searchNoResultsTitle(String query) {
    return 'نتیجه‌ای برای «$query» پیدا نشد';
  }

  @override
  String get searchNoResultsMessage =>
      'املای عبارت را بررسی کنید یا عبارت دیگری را جست‌وجو کنید.';

  @override
  String get searchFilterEmptyTitle => 'این دسته خالی است';

  @override
  String get searchFilterEmptyMessage =>
      'برای دیدن نتایج بیشتر فیلتر دیگری را امتحان کنید.';

  @override
  String searchCategoryMix(String name) {
    return 'میکس $name';
  }

  @override
  String searchCategoryMixDescription(String name) {
    return 'گلچینی تازه از بهترین آثار $name.';
  }

  @override
  String get librarySearchHint => 'جست‌وجو در کتابخانه';

  @override
  String get libraryCloseSearch => 'بستن جست‌وجو';

  @override
  String get libraryCreatePlaylist => 'ساخت فهرست پخش';

  @override
  String get libraryClearFilter => 'پاک کردن فیلتر';

  @override
  String get librarySortRecent => 'تازه اضافه‌شده';

  @override
  String get librarySortAlphabetical => 'به‌ترتیب الفبا';

  @override
  String get libraryListView => 'نمای فهرستی';

  @override
  String get libraryGridView => 'نمای شبکه‌ای';

  @override
  String get libraryEmptyTitle => 'هنوز چیزی اینجا نیست';

  @override
  String get libraryEmptyMessage =>
      'فهرست‌های پخش، هنرمندان و آلبوم‌های ذخیره‌شده اینجا نمایش داده می‌شوند.';

  @override
  String libraryNewPlaylistName(int number) {
    return 'فهرست پخش من شمارهٔ $number';
  }

  @override
  String get playlistDelete => 'حذف فهرست پخش';

  @override
  String get playlistLikedEmpty =>
      'آهنگ‌هایی که می‌پسندید اینجا نمایش داده می‌شوند.\nبرای ذخیرهٔ آهنگ روی قلب بزنید.';

  @override
  String get playlistOwnEmpty =>
      'برای فهرست پخشتان آهنگ پیدا کنید.\nاز منوی هر آهنگ «افزودن به فهرست پخش» را انتخاب کنید.';

  @override
  String get playlistEmpty => 'این فهرست پخش خالی است.';

  @override
  String get albumNoTracks => 'آهنگی از این آلبوم در دسترس نیست.';

  @override
  String albumMoreBy(String name) {
    return 'آثار بیشتر از $name';
  }

  @override
  String get artistPopular => 'پرطرفدار';

  @override
  String get artistNoPopular => 'هنوز آهنگ پرطرفداری نیست.';

  @override
  String get artistNoAlbums => 'هنوز آلبومی در دسترس نیست.';

  @override
  String get artistNoSongs => 'هنوز آهنگی در دسترس نیست.';

  @override
  String get artistDiscography => 'آثار منتشرشده';

  @override
  String get artistFollow => 'دنبال کردن';

  @override
  String get artistFollowing => 'دنبال می‌کنید';

  @override
  String get artistLatestRelease => 'تازه‌ترین اثر';

  @override
  String get artistAlbums => 'آلبوم‌ها';

  @override
  String get artistSingles => 'تک‌آهنگ‌ها و آلبوم‌های کوتاه';

  @override
  String get artistRelated => 'محبوب دیگر طرفداران';

  @override
  String get artistAbout => 'درباره';

  @override
  String get artistGoToRadio => 'رفتن به رادیوی هنرمند';

  @override
  String artistFeaturing(String name) {
    return 'با حضور $name';
  }

  @override
  String get artistDiscoveredOn => 'محل کشف این هنرمند';

  @override
  String get artistRadioUnavailable => 'رادیوی این هنرمند در دسترس نیست';

  @override
  String get artistRadioFailed =>
      'رادیوی هنرمند پخش نشد. بعداً دوباره امتحان کنید.';

  @override
  String artistMonthlyListeners(String count) {
    return '$count شنونده در ماه';
  }

  @override
  String get playingFromPlaylist => 'در حال پخش از فهرست پخش';

  @override
  String get playingFromAlbum => 'در حال پخش از آلبوم';

  @override
  String get playingFromArtist => 'در حال پخش از آثار هنرمند';

  @override
  String get playingFromSearch => 'در حال پخش از نتایج جست‌وجو';

  @override
  String get playingFromLibrary => 'در حال پخش از کتابخانه';

  @override
  String get playingSong => 'در حال پخش آهنگ';

  @override
  String get playingFromPodcast => 'در حال پخش از پادکست';

  @override
  String get playingFromRadio => 'در حال پخش از رادیو';

  @override
  String get playingFromQueue => 'در حال پخش از صف';

  @override
  String get playingFromFeed => 'در حال پخش از کشف موسیقی';

  @override
  String get playingAutoplay => 'پیشنهاد برای شما';

  @override
  String get nowPlaying => 'در حال پخش';

  @override
  String get openNowPlaying => 'باز کردن صفحهٔ پخش';

  @override
  String get playerNothingPlayingTitle => 'چیزی پخش نمی‌شود';

  @override
  String get playerNothingPlayingMessage =>
      'برای شروع یک آهنگ، آلبوم یا فهرست پخش انتخاب کنید.';

  @override
  String get playerIdleHint => 'چیزی پخش نمی‌شود. چیزی برای شنیدن انتخاب کنید';

  @override
  String get playerThisDevice => 'در حال گوش دادن با این دستگاه';

  @override
  String get playerShuffleOn => 'فعال کردن پخش تصادفی';

  @override
  String get playerShuffleOff => 'غیرفعال کردن پخش تصادفی';

  @override
  String get playerRepeatOn => 'فعال کردن تکرار';

  @override
  String get playerRepeatOneOn => 'تکرار همین آهنگ';

  @override
  String get playerRepeatOff => 'غیرفعال کردن تکرار';

  @override
  String get playerNext => 'بعدی';

  @override
  String get playerPrevious => 'قبلی';

  @override
  String get playerMute => 'قطع صدا';

  @override
  String get playerUnmute => 'وصل صدا';

  @override
  String get playerLyricsFullscreen => 'متن آهنگ در نمای تمام‌صفحه';

  @override
  String get playerSwipeHint => 'برای عوض کردن آهنگ روی تصویر جلد بکشید';

  @override
  String get playbackErrorSignIn => 'برای پخش موسیقی وارد شوید';

  @override
  String get playbackErrorWebSignIn =>
      'برای پخش کامل آهنگ‌ها ابتدا از طریق وب وارد شوید';

  @override
  String get webLoginAction => 'ورود از طریق وب';

  @override
  String get webLoginSuccess =>
      'ورود از طریق وب انجام شد. پخش کامل آهنگ‌ها آماده است';

  @override
  String playbackErrorUnavailable(String track) {
    return '«$track» فعلاً در دسترس نیست';
  }

  @override
  String playbackErrorSkipped(String track) {
    return '«$track» فعلاً در دسترس نیست و از آن گذشتیم';
  }

  @override
  String playbackErrorNetwork(String track) {
    return '«$track» بارگیری نشد. اتصال اینترنت را بررسی کنید.';
  }

  @override
  String playbackErrorThrottled(String track) {
    return 'به دلیل محدودیت درخواست‌ها در اسپاتیفای، «$track» پخش نشد. چند دقیقهٔ دیگر دوباره امتحان کنید.';
  }

  @override
  String get playbackErrorRegionBlocked =>
      'اتصال شما از سرزمین اصلی چین است و اسپاتیفای در این منطقه کار نمی‌کند. به سروری خارج از چین وصل شوید و دوباره امتحان کنید';

  @override
  String get regionCheckSectionTitle => 'بررسی منطقهٔ شبکه';

  @override
  String get regionCheckSectionSubtitle =>
      'پیش از ورود یا پخش، منطقهٔ اتصال را بررسی می‌کند. اگر اتصال از سرزمین اصلی چین باشد، پخش فهرست متوقف می‌شود';

  @override
  String get regionCheckEnabled => 'فعال کردن بررسی منطقه';

  @override
  String get regionCheckEnabledHint =>
      'با خاموش کردن این گزینه، بررسی انجام نمی‌شود و مانعی برای ورود یا پخش ایجاد نمی‌کند';

  @override
  String get regionCheckOnNetworkChange => 'بررسی دوباره پس از تغییر شبکه';

  @override
  String get regionCheckOnNetworkChangeHint =>
      'پس از تغییر وای‌فای یا پراکسی دوباره بررسی می‌شود. در صورت غیرفعال بودن، نتیجهٔ قبلی تا اجرای بعدی معتبر می‌ماند';

  @override
  String get regionCheckSkipThisRun => 'رد کردن بررسی تا اجرای بعدی';

  @override
  String get regionCheckSkipThisRunHint =>
      'فقط برای این نوبت است. در اجرای بعدی بررسی از سر گرفته می‌شود';

  @override
  String get playbackErrorRegionSkipAction => 'رد کردن این بار';

  @override
  String playbackErrorWidevine(String track) {
    return 'رمزگشایی «$track» ممکن نیست. این دستگاه از Widevine DRM پشتیبانی نمی‌کند';
  }

  @override
  String playbackErrorFairPlay(String track) {
    return 'رمزگشایی «$track» ممکن نیست. دستگاه نتوانست نشست FairPlay ایجاد کند';
  }

  @override
  String playbackErrorAutoPaused(int count) {
    return 'پخش $count آهنگ پیاپی ممکن نبود و پخش متوقف شد';
  }

  @override
  String get detailSignInRequired => 'برای دیدن این بخش وارد شوید';

  @override
  String get detailLoadFailed =>
      'بارگیری انجام نشد. اتصال اینترنت را بررسی و دوباره امتحان کنید.';

  @override
  String get queueTitle => 'صف پخش';

  @override
  String get queueNextInQueue => 'بعدی در صف';

  @override
  String get queueClear => 'پاک کردن صف';

  @override
  String get queueNextUp => 'در ادامه';

  @override
  String queueNextFrom(String name) {
    return 'در ادامه از $name';
  }

  @override
  String get queueEmpty => 'چیزی در صف پخش نیست';

  @override
  String get lyricsTitle => 'متن آهنگ';

  @override
  String get lyricsNotPlaying => 'در حال پخش نیست';

  @override
  String get lyricsNothingPlayingMessage =>
      'آهنگی پخش کنید تا متن آن را اینجا ببینید.';

  @override
  String get lyricsUnavailableTitle => 'متن آهنگ در دسترس نیست';

  @override
  String get lyricsUnavailableMessage =>
      'هنوز متن این آهنگ را نداریم.\nاز موسیقی لذت ببرید!';

  @override
  String get lyricsUnsynced => 'متن هنوز با آهنگ هماهنگ نشده است.';

  @override
  String get lyricsFromLrclib => 'متن از LRCLIB';

  @override
  String get lyricsFromQqMusic => 'متن از QQ Music';

  @override
  String get lyricsFromNetease => 'متن از NetEase Music';

  @override
  String get lyricsFromAmllTtml => 'متن از AMLL TTML';

  @override
  String get lyricsFromSpotify => 'متن از اسپاتیفای';

  @override
  String get lyricsImmersive => 'نمای فراگیر متن آهنگ';

  @override
  String get lyricsExpand => 'گسترش متن آهنگ';

  @override
  String get lyricsCollapse => 'جمع کردن متن آهنگ';

  @override
  String get lyricsExitImmersive => 'خروج از متن آهنگ (Esc)';

  @override
  String get lyricsFillScreen => 'نمای تمام‌صفحه (F11)';

  @override
  String get lyricsFillWindow => 'اندازهٔ پنجره (F11)';

  @override
  String get lyricsPinControls => 'ثابت نگه داشتن کنترل‌ها';

  @override
  String get lyricsUnpinControls => 'برداشتن سنجاق کنترل‌ها';

  @override
  String get deviceConnectTitle => 'اتصال به دستگاه';

  @override
  String get deviceConnectShort => 'اتصال';

  @override
  String get deviceConnectDescription =>
      'با Spotify Connect می‌توانید موسیقی را روی رایانه، گوشی یا بلندگوی هوشمند خود پخش کنید.';

  @override
  String get deviceCurrent => 'دستگاه پخش فعلی';

  @override
  String get deviceSpotifyConnect => 'Spotify Connect';

  @override
  String get connectThisDevice => 'این دستگاه';

  @override
  String get connectTakeOver => 'ادامهٔ پخش در اینجا';

  @override
  String connectPlayingOn(String device) {
    return 'در حال پخش روی $device';
  }

  @override
  String get connectOtherDevices => 'انتخاب دستگاه دیگر';

  @override
  String get connectNoDevices => 'دستگاه دیگری پیدا نشد';

  @override
  String get connectNoDevicesHint =>
      'اسپاتیفای را با همین حساب روی گوشی، رایانه یا بلندگو باز کنید';

  @override
  String get connectUnavailable =>
      'برای کنترل اسپاتیفای روی دستگاه‌های دیگر، با روش دسکتاپ وارد شوید';

  @override
  String get connectConnecting => 'در حال اتصال به Spotify Connect…';

  @override
  String get connectOffline => 'اتصال قطع شد. تلاش مجدد…';

  @override
  String get connectSameNetwork => 'در همین شبکه';

  @override
  String get connectCommandFailed =>
      'انجام نشد. ممکن است حساب رایگان از این فرمان از راه دور پشتیبانی نکند';

  @override
  String connectVolumeUnsupported(String device) {
    return '$device از تنظیم صدا از راه دور پشتیبانی نمی‌کند';
  }

  @override
  String get connectVolume => 'بلندی صدای دستگاه';

  @override
  String get trackAddToPlaylist => 'افزودن به فهرست پخش';

  @override
  String get trackAddToQueue => 'افزودن به صف';

  @override
  String get trackGoToAlbum => 'رفتن به آلبوم';

  @override
  String get trackGoToRadio => 'رفتن به رادیوی آهنگ';

  @override
  String get trackViewCredits => 'دیدن عوامل اثر';

  @override
  String get creditsTitle => 'عوامل اثر';

  @override
  String get creditsSources => 'منابع';

  @override
  String get creditsEmpty => 'اطلاعات عوامل این آهنگ در دسترس نیست';

  @override
  String get radioUnavailable => 'رادیوی این آهنگ در دسترس نیست';

  @override
  String trackGoToArtist(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'رفتن به صفحهٔ هنرمندان',
      one: 'رفتن به صفحهٔ هنرمند',
    );
    return '$_temp0';
  }

  @override
  String get trackNewPlaylist => 'فهرست پخش جدید';

  @override
  String get trackQuickAdd => 'افزودن';

  @override
  String get trackQuickLike => 'پسندیدن';

  @override
  String get trackQuickLiked => 'پسندیده‌اید';

  @override
  String get toastLikeAdded => 'به آهنگ‌های پسندیده اضافه شد';

  @override
  String get toastLikeRemoved => 'از آهنگ‌های پسندیده حذف شد';

  @override
  String get toastAddedToQueue => 'به صف اضافه شد';

  @override
  String get shareCopyLink => 'کپی پیوند';

  @override
  String get shareCopyUri => 'کپی URI';

  @override
  String get shareOpenWeb => 'باز کردن در وب';

  @override
  String get shareCopied => 'کپی شد';

  @override
  String get shareEmbedTitle => 'جاسازی';

  @override
  String get shareEmbedSubtitle =>
      'برای نمایش پخش‌کنندهٔ اسپاتیفای، کد را در HTML صفحهٔ خود بچسبانید';

  @override
  String get shareEmbedStandard => 'استاندارد';

  @override
  String get shareEmbedCompact => 'فشرده';

  @override
  String get shareEmbedDark => 'تیره';

  @override
  String get shareEmbedCopy => 'کپی کد';

  @override
  String get shareEmbedUnavailable =>
      'WebView سیستم در دسترس نیست. همچنان می‌توانید کد جاسازی زیر را کپی کنید.';

  @override
  String get shareEmbedFailed =>
      'پخش‌کنندهٔ جاسازی‌شدهٔ اسپاتیفای بارگیری نشد. اتصال اینترنت را بررسی و دوباره امتحان کنید.';

  @override
  String toastAddedTo(String name) {
    return 'به $name اضافه شد';
  }

  @override
  String toastAddToPlaylistFailed(String name) {
    return 'افزودن به $name انجام نشد. بعداً دوباره امتحان کنید.';
  }

  @override
  String toastAlreadyIn(String name) {
    return 'از قبل در $name است';
  }

  @override
  String get createPlaylistTitle => 'برای فهرست پخش نامی انتخاب کنید';

  @override
  String get createPlaylistHint => 'نام فهرست پخش';

  @override
  String get createPlaylistDefaultName => 'فهرست پخش من';

  @override
  String get settingsAppearanceSection => 'ظاهر';

  @override
  String get settingsThemeMode => 'پوسته';

  @override
  String get settingsThemeSystem => 'مطابق سیستم';

  @override
  String get settingsThemeLight => 'روشن';

  @override
  String get settingsThemeDark => 'تیره';

  @override
  String get settingsPureBlack => 'مشکی خالص';

  @override
  String get settingsPureBlackSubtitle =>
      'در حالت تیره از مشکی خالص استفاده می‌کند تا مصرف باتری نمایشگرهای OLED کمتر شود';

  @override
  String get settingsAccentSection => 'رنگ تأکیدی';

  @override
  String get settingsAccentCustom => 'رنگ دلخواه';

  @override
  String get settingsDynamicAccent => 'هماهنگ با جلد آلبوم';

  @override
  String get settingsDynamicAccentSubtitle =>
      'رنگ تأکیدی با تصویر جلد آهنگ در حال پخش تغییر می‌کند';

  @override
  String get settingsGlassSection => 'جنس عناصر';

  @override
  String get settingsGlassPreview => 'پیش‌نمایش شیشه';

  @override
  String get settingsGlassBlur => 'میزان تاری';

  @override
  String get settingsGlassOpacity => 'میزان کدری';

  @override
  String get settingsGlassMaterial => 'جنس عناصر';

  @override
  String get settingsGlassMaterialLiquid => 'MD3E';

  @override
  String get settingsGlassMaterialNative => 'شیشهٔ مایع بومی';

  @override
  String get settingsNativeGlassNote =>
      'در iOS 26 و بالاتر از شیشهٔ مایع و در نسخه‌های قدیمی‌تر از جلوهٔ تاری سیستم استفاده می‌شود. حالت ذخیرهٔ انرژی شیشهٔ بومی را خاموش می‌کند.';

  @override
  String get settingsGlassMaterialImmersive => 'نور فراگیر HarmonyOS';

  @override
  String get settingsImmersiveGlassNote =>
      'در HarmonyOS نوار پایین، منوها، پنجره‌های تأیید و پیام‌های کوتاه با جلوهٔ نور فراگیر نمایش داده می‌شوند. سایر بخش‌ها ظاهر MD3E دارند. حالت ذخیرهٔ انرژی این جلوه را خاموش می‌کند.';

  @override
  String get settingsImmersiveGlassUnsupported =>
      'این دستگاه جلوهٔ نور فراگیر ندارد. این قابلیت به HarmonyOS 7.0 یا بالاتر نیاز دارد و فعلاً از ظاهر MD3E استفاده می‌شود.';

  @override
  String get settingsGlassMaterialHyper => 'شیشه با نور ملایم (آزمایشی)';

  @override
  String get settingsHyperGlassPreview => 'شیشه با نور ملایم';

  @override
  String get settingsHyperBlurPreview => 'تاری';

  @override
  String get settingsHyperGlassNote =>
      'شیشه با نور ملایم (آزمایشی) در منوها، پنجره‌ها، پنل‌های پایین، پیام‌های کوتاه، نوار پایین و پخش‌کننده از جلوه‌های HyperOS استفاده می‌کند. سایه‌زن‌ها پس از اجرا در پس‌زمینه کامپایل می‌شوند.';

  @override
  String get settingsTextShapeSection => 'متن و شکل';

  @override
  String get settingsFontScale => 'اندازهٔ متن';

  @override
  String get settingsFontPreview => 'درخشان‌ترین ستارهٔ آسمان شب';

  @override
  String get settingsCornerStyle => 'گوشه‌ها';

  @override
  String get settingsCornerRounded => 'گرد';

  @override
  String get settingsCornerStandard => 'استاندارد';

  @override
  String get settingsCornerSquare => 'مربعی';

  @override
  String get settingsPlaybackSection => 'پخش';

  @override
  String get settingsAutoplay => 'پخش خودکار';

  @override
  String get settingsAutoplaySubtitle =>
      'پس از پایان موسیقی، آهنگ‌های مشابه پخش شوند';

  @override
  String get settingsGestureSection => 'حرکت‌های کشیدنی';

  @override
  String get settingsCategoryAccount => 'حساب کاربری و اتصال';

  @override
  String get settingsCategoryPlayback => 'پخش و متن آهنگ';

  @override
  String get settingsCategoryAppearance => 'ظاهر و زبان';

  @override
  String get settingsCategoryStorage => 'فضای ذخیره‌سازی و پشتیبان‌گیری';

  @override
  String get settingsCategoryStartup => 'راه‌اندازی و میان‌برها';

  @override
  String get settingsCategoryAbout => 'اطلاعات برنامه';

  @override
  String get settingsSmartPrevious => 'دکمهٔ هوشمند آهنگ قبلی';

  @override
  String get settingsSmartPreviousSubtitle =>
      'در ۳٫۵ ثانیهٔ اول، دکمهٔ قبلی به آهنگ قبل می‌رود و پس از آن آهنگ فعلی را از ابتدا پخش می‌کند';

  @override
  String get settingsSwipePlayNext => 'کشیدن به راست برای پخش بعدی';

  @override
  String get settingsSwipePlayNextSubtitle =>
      'در فهرست‌های پخش و آلبوم‌ها آهنگی را به راست بکشید تا بلافاصله بعد از آهنگ فعلی پخش شود';

  @override
  String get settingsSwipeLibrary => 'کشیدن به چپ برای افزودن به کتابخانه';

  @override
  String get settingsSwipeLibrarySubtitle =>
      'در فهرست‌های پخش و آلبوم‌ها آهنگی را به چپ بکشید تا آن را به آهنگ‌های پسندیدهٔ اسپاتیفای اضافه یا از آن‌ها حذف کنید';

  @override
  String get settingsLyricsKeepAwake => 'روشن ماندن صفحه هنگام نمایش متن آهنگ';

  @override
  String get settingsLyricsKeepAwakeSubtitle =>
      'هنگام نمایش متن آهنگ، صفحه خاموش نمی‌شود. نمایش طولانی یک تصویر ثابت ممکن است رد دائمی روی نمایشگر OLED به جا بگذارد';

  @override
  String get settingsLyricsKeepAwakeWarningTitle =>
      'هنگام نمایش متن آهنگ، صفحه روشن بماند؟';

  @override
  String get settingsLyricsKeepAwakeWarningMessage =>
      'تا وقتی متن آهنگ باز است، صفحه خودکار خاموش نمی‌شود و باتری بیشتری مصرف می‌کند.\n\nدر نمایشگرهای OLED و AMOLED، نمایش طولانی یک تصویر ثابت مانند پس‌زمینهٔ متن یا دکمه‌ها ممکن است باعث ماندگاری دائمی رد تصویر شود. وقتی از گوشی استفاده نمی‌کنید، متن آهنگ را ببندید یا گوشی را قفل کنید.';

  @override
  String get settingsLyricsKeepAwakeEnable => 'در هر صورت روشن شود';

  @override
  String get settingsLyricsRhythm => 'هماهنگی پس‌زمینهٔ متن با ضرب‌آهنگ';

  @override
  String get settingsLyricsRhythmSubtitle =>
      'با هر ضرب، نقطه‌ای تازه از پس‌زمینه به رنگ‌های جلد روشن می‌شود و می‌چرخد. هنگام مکث، پس‌زمینه مانند قبل آزادانه حرکت می‌کند';

  @override
  String get toastPlayNext => 'پخش در نوبت بعد';

  @override
  String get settingsPauseAfterFailures => 'توقف پس از چند خطای پیاپی پخش';

  @override
  String settingsPauseAfterFailuresSubtitle(int count) {
    return 'پس از $count آهنگ پیاپی که پخش نمی‌شوند، رد کردن خودکار متوقف شود';
  }

  @override
  String get settingsMotionSection => 'حرکت';

  @override
  String get settingsCollapseMiniPlayer =>
      'جمع شدن پخش‌کنندهٔ کوچک هنگام پیمایش';

  @override
  String get settingsCollapseMiniPlayerSubtitle =>
      'صفحه را به بالا بکشید تا نوار پایین جمع شود. برای باز کردن آن به ابتدای صفحه بروید یا دکمهٔ سمت چپ را بزنید.';

  @override
  String get settingsReduceMotion => 'کاهش حرکت';

  @override
  String get settingsReduceMotionSubtitle =>
      'حرکت پس‌زمینه، پویانمایی جابه‌جایی بین صفحه‌ها و جلوه‌های حرکت نشانگر را خاموش می‌کند';

  @override
  String get settingsIncreaseContrast => 'افزایش کنتراست';

  @override
  String get settingsIncreaseContrastSubtitle =>
      'تفاوت رنگ پیش‌زمینه و پس‌زمینه را بیشتر می‌کند. صفحه‌های آلبوم از پس‌زمینهٔ عادی استفاده می‌کنند.';

  @override
  String get settingsPowerSaving => 'ذخیرهٔ انرژی';

  @override
  String get settingsPowerSavingSubtitle =>
      'شیشه مات می‌شود و حرکت پس‌زمینهٔ متن متوقف می‌شود. پیمایش و جلوه‌های متن باقی می‌مانند';

  @override
  String get settingsFrameRate => 'محدودیت نرخ فریم';

  @override
  String get settingsFrameRateSubtitle =>
      'مقادیر کمتر مصرف پردازندهٔ گرافیکی را به‌طور محسوسی کاهش می‌دهند. سرعت پویانمایی تغییری نمی‌کند';

  @override
  String get settingsFrameRateFollow => 'نمایشگر';

  @override
  String get settingsFrameRateCustom => 'دلخواه';

  @override
  String settingsFrameRateValue(int fps) {
    return '$fps فریم‌برثانیه';
  }

  @override
  String get settingsResetAppearance => 'بازنشانی ظاهر';

  @override
  String get settingsCustomColorTitle => 'رنگ تأکیدی دلخواه';

  @override
  String get settingsHue => 'فام';

  @override
  String get settingsSaturation => 'اشباع';

  @override
  String get settingsBrightness => 'روشنایی';

  @override
  String get settingsLanguageSection => 'زبان';

  @override
  String get settingsLanguage => 'زبان برنامه';

  @override
  String get settingsLanguageSubtitle =>
      'روی زبان متن‌های دریافتی از اسپاتیفای، مثل عنوان‌های صفحهٔ خانه، هم اثر می‌گذارد';

  @override
  String get settingsLanguageSystem => 'مطابق سیستم';

  @override
  String get settingsLanguageZh => '简体中文';

  @override
  String get settingsLanguageEn => 'English';

  @override
  String get settingsStorageSection => 'فضای ذخیره‌سازی';

  @override
  String get settingsAudioCache => 'حافظهٔ موقت صدا';

  @override
  String settingsAudioCacheUsage(String used, String limit) {
    return '$used از $limit استفاده شده است';
  }

  @override
  String get settingsAudioCacheCalculating => 'در حال محاسبه…';

  @override
  String get settingsAudioCacheLimit => 'سقف حافظهٔ موقت';

  @override
  String get settingsAudioCacheLimitSubtitle =>
      'آهنگ‌هایی که مدت بیشتری از آخرین پخششان گذشته، زودتر پاک می‌شوند';

  @override
  String get settingsClearAudioCache => 'پاک کردن حافظهٔ موقت صدا';

  @override
  String get settingsClearAudioCacheTitle => 'حافظهٔ موقت صدا پاک شود؟';

  @override
  String get settingsClearAudioCacheMessage =>
      'آهنگ‌های دانلودشده پاک می‌شوند و هنگام پخش دوباره دانلود خواهند شد. آهنگ در حال پخش حفظ می‌شود.';

  @override
  String settingsAudioCacheCleared(String size) {
    return '$size فضا آزاد شد';
  }

  @override
  String get settingsLyricsSection => 'متن آهنگ';

  @override
  String get settingsLyricsFocusPosition => 'موقعیت خط فعلی';

  @override
  String get settingsLyricsFocusPositionSubtitle =>
      'جای خط فعلی را در محدودهٔ نمایش متن تنظیم کنید. مقدار بیشتر، خط را پایین‌تر می‌برد.';

  @override
  String get lyricsTranslationFromNetease => 'ترجمه‌های کاربران NetEase Music';

  @override
  String get lyricsTranslationFromQqMusic => 'ترجمه‌های QQ Music';

  @override
  String get lyricsTranslationFromAmllTtml => 'ترجمه‌های AMLL TTML';

  @override
  String get settingsLyricsSize => 'اندازهٔ متن آهنگ';

  @override
  String get settingsLyricsAlign => 'تراز';

  @override
  String get settingsLyricsAlignLeft => 'چپ';

  @override
  String get settingsLyricsAlignCenter => 'وسط';

  @override
  String get settingsLyricsImmersiveScreen =>
      'نمای تمام‌صفحهٔ متن، کل نمایشگر را بپوشاند';

  @override
  String get settingsLyricsImmersiveScreenSubtitle =>
      'در صورت خاموش بودن، متن فقط پنجره را پر می‌کند. در نمای تمام‌صفحهٔ متن با F11 بین دو حالت جابه‌جا شوید';

  @override
  String get settingsLyricsFallback => 'دریافت متن‌های یافت‌نشده';

  @override
  String get settingsLyricsFallbackSubtitle =>
      'اگر اسپاتیفای متن هماهنگ با زمان ندارد، متن به زبان اصلی از کتابخانهٔ آزاد LRCLIB دریافت شود';

  @override
  String get settingsLyricsSourceOrder => 'اولویت منابع متن آهنگ';

  @override
  String get settingsLyricsSourceOrderSubtitle =>
      'برای تغییر ترتیب، دستگیره را بکشید. متن اصلی و ترجمهٔ چینی به‌ترتیب از منابع بالاتر جست‌وجو می‌شوند.';

  @override
  String get settingsLyricsSourceAmllTtml => 'AMLL TTML';

  @override
  String get settingsLyricsSourceSpotify => 'اسپاتیفای';

  @override
  String get settingsLyricsSourceQqMusic => 'QQ Music';

  @override
  String get settingsLyricsSourceNetease => 'NetEase Music';

  @override
  String get settingsLyricsSourceLrclib => 'LRCLIB';

  @override
  String get settingsLyricsSourceRoleAmllTtml =>
      'متن واژه‌به‌واژه، ترجمه و تلفظ';

  @override
  String get settingsLyricsSourceRoleSpotify => 'متن اصلی و ترجمهٔ داخلی';

  @override
  String get settingsLyricsSourceRoleLrclib => 'متن اصلی و ترجمه';

  @override
  String get settingsLyricsSourceRoleCommunity =>
      'متن واژه‌به‌واژه، ترجمهٔ چینی و تلفظ';

  @override
  String get settingsLyricsSourceDisabled =>
      'در «دریافت متن‌های یافت‌نشده» غیرفعال شده است';

  @override
  String get settingsLyricsSourceDrag => 'برای تغییر ترتیب بکشید';

  @override
  String get settingsLyricsBilingual => 'ترجمهٔ متن آهنگ توسط کاربران';

  @override
  String get settingsLyricsBilingualSubtitle =>
      'ترجمهٔ چینی ابتدا از QQ Music، سپس از NetEase و در صورت فعال بودن منبع جایگزین، در نهایت از LRCLIB پیش‌بارگیری می‌شود. متن نوار وظیفه نیز از آن استفاده می‌کند. با خاموش کردن این گزینه همچنان جست‌وجوی دستی و خودکار ممکن است. عنوان آهنگ و نام هنرمند به این منابع فرستاده می‌شود.';

  @override
  String get settingsTaskbarLyricsSection => 'متن آهنگ در نوار وظیفه';

  @override
  String get settingsTaskbarLyrics => 'نمایش متن آهنگ روی نوار وظیفه';

  @override
  String get settingsTaskbarLyricsSubtitle =>
      'اگر نمادها وسط باشند، متن در سمت چپ و اگر چپ‌چین باشند، کنار بخش اعلان‌ها ظاهر می‌شود. روی نوار عمودی غیرفعال است. برای کنترل پخش نشانگر را روی متن ببرید، برای باز کردن Flutify کلیک و برای بارگیری دوبارهٔ متن راست‌کلیک کنید';

  @override
  String get settingsTaskbarLyricsColor => 'رنگ متن';

  @override
  String get settingsTaskbarLyricsCustomColor => 'رنگ دلخواه';

  @override
  String get settingsTaskbarLyricsChangeColor => 'تغییر';

  @override
  String get settingsTaskbarLyricsOpacity => 'میزان کدری';

  @override
  String get settingsTaskbarLyricsFontSize => 'اندازهٔ قلم';

  @override
  String get settingsTaskbarLyricsOffset => 'موقعیت افقی';

  @override
  String get settingsTaskbarLyricsOffsetSubtitle =>
      'اگر متن روی نمادها قرار گرفته، آن را به چپ یا راست بکشید';

  @override
  String get settingsHomeWidgetsSection => 'ویجت‌های صفحهٔ اصلی';

  @override
  String get settingsHomeWidgetsSubtitle =>
      'در HyperOS، پایین فهرست ویجت‌ها در بخش ویجت‌های اندروید Flutify را پیدا کنید یا همین‌جا روی «افزودن» بزنید. برای تغییر اندازه لمس کنید و نگه دارید';

  @override
  String get homeWidgetNowPlaying => 'نوار پخش';

  @override
  String get homeWidgetNowPlayingDesc =>
      'نوار باریک با جلد، عنوان و دکمه‌های قبلی، پخش و بعدی. اندازهٔ پیش‌فرض ۴×۱';

  @override
  String get homeWidgetAlbumCard => 'کارت آلبوم';

  @override
  String get homeWidgetAlbumCardDesc =>
      'تصویر بزرگ با رنگ‌های برگرفته از جلد. اندازهٔ پیش‌فرض ۴×۲';

  @override
  String get homeWidgetCover => 'جلد';

  @override
  String get homeWidgetCoverDesc =>
      'تصویر سرتاسری جلد با دکمهٔ پخش. اندازهٔ پیش‌فرض ۲×۲';

  @override
  String get homeWidgetUpNext => 'در ادامه';

  @override
  String get homeWidgetUpNextDesc =>
      'آهنگ فعلی و صف پخش. برای پخش روی هر ردیف بزنید. اندازهٔ پیش‌فرض ۴×۳';

  @override
  String get homeWidgetAdd => 'افزودن';

  @override
  String get homeWidgetPinUnsupported =>
      'این راه‌انداز نمی‌تواند از داخل برنامه ویجت اضافه کند. صفحهٔ اصلی را لمس کنید و نگه دارید، سپس ویجت را از فهرست اضافه کنید';

  @override
  String get settingsCopyLog => 'کپی گزارش عیب‌یابی';

  @override
  String get settingsCopyLogSubtitle =>
      'هنگام گزارش مشکل آن را بچسبانید. گزارش شامل رویدادهای اجراست و گذرواژه‌ها در آن نیستند';

  @override
  String get settingsCopyLogDone => 'گزارش در کلیپ‌بورد کپی شد';

  @override
  String get settingsCopyLogEmpty => 'هنوز گزارشی نیست';

  @override
  String get settingsExportLog => 'خروجی گرفتن از گزارش عیب‌یابی';

  @override
  String get settingsExportLogSubtitle =>
      'ذخیرهٔ گزارش کامل اجرا در فایل ‎.log یا ‎.txt';

  @override
  String get settingsExportLogFormat => 'انتخاب قالب خروجی';

  @override
  String settingsExportLogDone(String path) {
    return 'گزارش ذخیره شد در $path';
  }

  @override
  String get settingsExportLogFailed => 'ذخیرهٔ گزارش ناموفق بود';

  @override
  String get taskbarLyricsColorAuto => 'خودکار';

  @override
  String get taskbarLyricsColorWhite => 'سفید';

  @override
  String get taskbarLyricsColorBlack => 'مشکی';

  @override
  String get taskbarLyricsColorAccent => 'رنگ تأکیدی';

  @override
  String get taskbarLyricsColorCustom => 'دلخواه';

  @override
  String get taskbarLyricsMenuOpen => 'باز کردن Flutify';

  @override
  String get taskbarLyricsMenuRefetch => 'بارگیری دوبارهٔ متن آهنگ';

  @override
  String get taskbarLyricsMenuDisable => 'خاموش کردن متن نوار وظیفه';

  @override
  String get taskbarLyricsPreviewLine1 =>
      'متن هم‌زمان با پخش آهنگ اینجا حرکت می‌کند';

  @override
  String get taskbarLyricsPreviewLine2 =>
      'برای رد کردن یا مکث، نشانگر را اینجا ببرید';

  @override
  String get taskbarLyricsPreviewLine3 =>
      'رنگ و میزان کدری بی‌درنگ اعمال می‌شوند';

  @override
  String get settingsOff => 'خاموش';

  @override
  String get settingsNormalize => 'یکسان‌سازی بلندی صدا';

  @override
  String get settingsNormalizeSubtitle =>
      'با داده‌های بلندی صدای اسپاتیفای، صدای آهنگ‌های بلند را تا سطحی یکسان کاهش می‌دهد';

  @override
  String get settingsVolumeGain => 'تنظیم بهرهٔ صدا';

  @override
  String get settingsVolumeGainSubtitle =>
      'اگر صدای خروجی همیشه زیاد است، مثلاً هنگام استفاده از هدفون، این گزینه را برای کاهش صدا روشن کنید';

  @override
  String get settingsVolumeGainAmount => 'میزان بهره';

  @override
  String settingsDecibels(String value) {
    return '$value دسی‌بل';
  }

  @override
  String get settingsFade => 'محو تدریجی بین آهنگ‌ها';

  @override
  String get settingsFadeSubtitle =>
      'صدای آهنگ در پایان آرام‌آرام کم و صدای آهنگ بعدی به‌تدریج زیاد می‌شود';

  @override
  String settingsSeconds(int count) {
    return '$count ثانیه';
  }

  @override
  String get settingsStartupSection => 'راه‌اندازی';

  @override
  String get settingsStartPage => 'صفحهٔ آغازین';

  @override
  String get settingsStartPageHome => 'خانه';

  @override
  String get settingsStartPageLibrary => 'کتابخانه';

  @override
  String get settingsStartPageLast => 'آخرین صفحه';

  @override
  String get settingsDefaultRepeat => 'حالت پیش‌فرض تکرار';

  @override
  String get settingsDefaultRepeatSubtitle =>
      'حالت تکراری که هنگام تغییر فهرست پخش یا آلبوم اعمال می‌شود';

  @override
  String get settingsRepeatOff => 'بدون تکرار';

  @override
  String get settingsRepeatList => 'تکرار فهرست';

  @override
  String get settingsRepeatTrack => 'تکرار آهنگ';

  @override
  String get settingsRememberWindow => 'به‌خاطر سپردن اندازه و جای پنجره';

  @override
  String get settingsRememberWindowSubtitle =>
      'در اجرای بعدی بازیابی می‌شود. اگر نمایشگر قبلی در دسترس نباشد، پنجره دوباره وسط صفحه قرار می‌گیرد';

  @override
  String get settingsSpotifyLinks => 'باز کردن پیوندهای اسپاتیفای با Flutify';

  @override
  String get settingsSpotifyLinksSubtitle =>
      'پیوندهای ‎spotify:‎ در مرورگر یا برنامه‌های دیگر با Flutify پخش می‌شوند';

  @override
  String settingsSpotifyLinksOther(String app) {
    return 'در حال حاضر با $app باز می‌شود';
  }

  @override
  String get settingsSpotifyLinksSystem =>
      'در برنامه‌های پیش‌فرض ویندوز، برنامهٔ دیگری برای پیوندهای ‎spotify:‎ انتخاب شده است. در همان بخش Flutify را انتخاب کنید.';

  @override
  String get settingsConnectSection => 'Spotify Connect';

  @override
  String get settingsConnectEnabled => 'فعال کردن Spotify Connect';

  @override
  String get settingsConnectEnabledSubtitle =>
      'نمایش و کنترل پخش روی دستگاه‌های دیگر';

  @override
  String get settingsConnectDeviceName => 'نام دستگاه';

  @override
  String get settingsConnectDeviceNameSubtitle =>
      'نام Flutify در فهرست دستگاه‌های دیگر شما. برای استفاده از نام پیش‌فرض خالی بگذارید';

  @override
  String get settingsConnectUseDeviceName => 'استفاده از نام دستگاه';

  @override
  String get settingsConnectReportOnLaunch => 'همگام‌سازی پخش هنگام راه‌اندازی';

  @override
  String get settingsConnectReportOnLaunchSubtitle =>
      'به‌محض باز شدن Flutify، حتی پیش از پخش، آهنگ فعلی روی دستگاه‌های دیگر نمایش داده شود. این کار کنترل نشست غیرفعال را به دست می‌گیرد';

  @override
  String get settingsRemoteLyricsLead => 'جلو انداختن متن در پخش از راه دور';

  @override
  String get settingsRemoteLyricsLeadSubtitle =>
      'هنگام پخش روی دستگاه دیگر، اگر متن از آواز عقب است مقدار را زیاد و اگر جلو است کم کنید';

  @override
  String get settingsNetworkSection => 'شبکه';

  @override
  String get settingsProxy => 'پراکسی';

  @override
  String get settingsProxySystem => 'مطابق سیستم';

  @override
  String get settingsProxyNone => 'بدون پراکسی';

  @override
  String get settingsProxyManual => 'دستی';

  @override
  String settingsProxySystemDetected(String endpoint) {
    return 'پراکسی سیستم $endpoint';
  }

  @override
  String get settingsProxySystemEmpty =>
      'پراکسی سیستم تنظیم نشده است. اتصال مستقیم برقرار می‌شود';

  @override
  String get settingsProxySystemAuto =>
      'سیستم از پیکربندی خودکار پراکسی (PAC یا تشخیص خودکار) استفاده می‌کند';

  @override
  String get settingsProxyNoneSubtitle =>
      'همهٔ درخواست‌ها مستقیم و بدون پراکسی ارسال می‌شوند';

  @override
  String get settingsProxyManualSubtitle =>
      'نشانی و درگاه پراکسی HTTP را وارد کنید';

  @override
  String get settingsProxyServer => 'سرور پراکسی';

  @override
  String get settingsProxyHostHint => '127.0.0.1';

  @override
  String get settingsProxyPortHint => 'درگاه';

  @override
  String get settingsProxyInvalid =>
      'نشانی معتبر و درگاهی بین ۱ تا ۶۵۵۳۵ وارد کنید';

  @override
  String get settingsProxyAuth => 'احراز هویت پراکسی (اختیاری)';

  @override
  String get settingsProxyUsernameHint => 'نام کاربری';

  @override
  String get settingsProxyPasswordHint => 'گذرواژه';

  @override
  String get settingsProxyUsernameInvalid =>
      'نام کاربری نمی‌تواند دونقطه (:) داشته باشد. این نویسه نام کاربری را از گذرواژه جدا می‌کند و باعث می‌شود پراکسی اطلاعات ورود را نپذیرد';

  @override
  String get settingsProxyAuthIncomplete =>
      'در HTTPS می‌توانید فقط یکی از دو کادر را پر کنید. برای احراز هویت پراکسی HTTP هر دو لازم‌اند';

  @override
  String get settingsProxyTest => 'آزمایش اتصال';

  @override
  String get settingsProxyTesting => 'در حال اتصال به اسپاتیفای…';

  @override
  String settingsProxyTestOk(int ms) {
    return 'اتصال در $ms میلی‌ثانیه برقرار شد';
  }

  @override
  String settingsProxyTestFailed(String error) {
    return 'اتصال ناموفق بود. $error';
  }

  @override
  String get settingsProxyFootnote =>
      'فقط پراکسی HTTP پشتیبانی می‌شود. درگاه ترکیبی Clash یا v2rayN هم کار می‌کند. برای پراکسی دستی مثل سرور شخصی می‌توان نام کاربری و گذرواژه تعیین کرد. صفحهٔ ورود همیشه از تنظیمات پراکسی سیستم پیروی می‌کند.';

  @override
  String get settingsPrivacySection => 'حریم خصوصی';

  @override
  String get settingsClearSearchHistory => 'پاک کردن سابقهٔ جست‌وجو';

  @override
  String settingsSearchHistoryCount(int count) {
    return '$count جست‌وجو';
  }

  @override
  String get settingsSearchHistoryEmpty => 'سابقهٔ جست‌وجو خالی است';

  @override
  String get settingsClearLyricsCache => 'پاک کردن حافظهٔ موقت متن آهنگ';

  @override
  String get settingsClearLyricsCacheSubtitle =>
      'متن آهنگ‌ها دوباره از اسپاتیفای دریافت می‌شود';

  @override
  String get settingsCleared => 'پاک شد';

  @override
  String get settingsAboutSection => 'درباره';

  @override
  String get settingsVersion => 'نسخه';

  @override
  String get shortcutEditHint =>
      'روی میان‌بر کلیک کنید و کلیدهای جدید را فشار دهید. Esc برای لغو و Backspace برای پاک کردن است.';

  @override
  String get shortcutPressKeys => 'کلیدها را فشار دهید…';

  @override
  String get shortcutNone => 'تنظیم نشده';

  @override
  String get shortcutNeedsModifier =>
      'میان‌بر باید شامل Ctrl،‏ Alt یا Win باشد، مگر اینکه از کلیدهای تابعی (F1 تا F24) استفاده کنید.';

  @override
  String get shortcutUnsupportedKey =>
      'نمی‌توان این کلید را به‌عنوان میان‌بر سراسری ثبت کرد. کلید دیگری را امتحان کنید.';

  @override
  String shortcutConflict(String action) {
    return 'این میان‌بر قبلاً برای «$action» استفاده شده است.';
  }

  @override
  String get shortcutGlobalSection => 'میان‌برهای سراسری';

  @override
  String get shortcutGlobalHint =>
      'وقتی پنجره در پس‌زمینه است، پخش را کنترل کنید.';

  @override
  String shortcutGlobalFailed(String actions) {
    return 'این میان‌برهای سراسری ثبت نشدند. ممکن است برنامهٔ دیگری از آن‌ها استفاده کند. $actions';
  }

  @override
  String get shortcutResetAll => 'بازنشانی به پیش‌فرض‌ها';

  @override
  String get settingsCloseToTray => 'انتقال به بخش اعلان‌ها هنگام بستن';

  @override
  String get settingsCloseToTraySubtitle =>
      'پس از بستن پنجره، برنامه در بخش اعلان‌های سیستم فعال می‌ماند و موسیقی ادامه می‌یابد.';

  @override
  String get settingsPlatformSection => 'یکپارچگی با سیستم';

  @override
  String get settingsMediaControls => 'کنترل‌های رسانهٔ سیستم';

  @override
  String get settingsMediaControlsSubtitle =>
      'آهنگ را در کارت رسانهٔ دسکتاپ نشان می‌دهد و به کلیدهای رسانه‌ای صفحه‌کلید و دکمه‌های هدست پاسخ می‌دهد.';

  @override
  String get settingsJumpList => 'منوی راست‌کلیک نوار وظیفه';

  @override
  String get settingsJumpListSubtitle =>
      'برای کنترل پخش یا باز کردن فهرست‌های پخش، آلبوم‌ها و هنرمندان اخیر، روی نماد Flutify در نوار وظیفه راست‌کلیک کنید.';

  @override
  String get settingsIconShortcuts => 'میان‌برهای نماد برنامه';

  @override
  String get settingsIconShortcutsSubtitle =>
      'نماد Flutify را لمس کنید و نگه دارید تا پخش را ادامه دهید، جست‌وجو کنید یا آهنگ‌های پسندیده و موارد اخیر را باز کنید.';

  @override
  String get settingsAppleWidgets => 'ویجت‌ها و میان‌برها';

  @override
  String get settingsAppleWidgetsSubtitle =>
      'برای افزودن ویجت Flutify در iOS 17 و بالاتر، نقطه‌ای خالی از صفحهٔ اصلی را لمس کنید و نگه دارید. در iOS 16 و بالاتر، پخش، مکث و رد کردن در برنامهٔ Shortcuts در دسترس‌اند و با Siri کار می‌کنند.';

  @override
  String get settingsQuickTile => 'کاشی تنظیمات سریع';

  @override
  String get settingsQuickTileSubtitle =>
      'پنل اعلان‌ها را پایین بکشید تا آهنگ فعلی را ببینید. برای پخش یا مکث ضربه بزنید.';

  @override
  String get settingsQuickTileManual =>
      'آهنگ فعلی را در پنل اعلان‌ها ببینید و برای پخش یا مکث ضربه بزنید. برای فعال‌سازی، تنظیمات سریع را ویرایش کنید و Flutify را به آن بکشید.';

  @override
  String get settingsQuickTileAdd => 'افزودن';

  @override
  String get settingsQuickTilePresent => 'Flutify از قبل در تنظیمات سریع است';

  @override
  String get settingsQuickTileFailed =>
      'سیستم آن را اضافه نکرد. هنگام ویرایش تنظیمات سریع، خودتان آن را اضافه کنید';

  @override
  String get settingsBackPreview => 'پیش‌نمایش حرکت بازگشت';

  @override
  String get settingsBackPreviewSubtitle =>
      'با کشیدن از لبه، ابتدا صفحهٔ قبلی نشان داده می‌شود. برای بازگشت رها کنید یا برای ماندن به سمت لبه برگردید.';

  @override
  String get shortcutResume => 'ادامه';

  @override
  String get settingsDockMenu => 'منوی داک';

  @override
  String get settingsDockMenuSubtitle =>
      'برای کنترل پخش یا باز کردن فهرست‌های پخش، آلبوم‌ها و هنرمندان اخیر، روی نماد Flutify در داک راست‌کلیک کنید.';

  @override
  String get settingsMenuBarPlayer => 'پخش‌کنندهٔ نوار منو';

  @override
  String get settingsMenuBarPlayerSubtitle =>
      'نمادی به نوار منو اضافه می‌کند. برای مشاهدهٔ جلد و پیشرفت آهنگ و کنترل پخش روی آن کلیک کنید.';

  @override
  String get menuBarPlayerIdle => 'چیزی پخش نمی‌شود';

  @override
  String get iconMenuRecent => 'اخیراً پخش‌شده';

  @override
  String get mediaPlay => 'پخش';

  @override
  String get mediaPause => 'مکث';

  @override
  String get trayShow => 'نمایش Flutify';

  @override
  String get trayQuit => 'خروج از برنامه';

  @override
  String get settingsShortcuts => 'میان‌برهای صفحه‌کلید';

  @override
  String get settingsLicenses => 'مجوزهای متن‌باز';

  @override
  String get shortcutPlayPause => 'پخش یا مکث';

  @override
  String get shortcutNext => 'آهنگ بعدی';

  @override
  String get shortcutPrevious => 'آهنگ قبلی';

  @override
  String get shortcutVolumeUp => 'افزایش صدا';

  @override
  String get shortcutVolumeDown => 'کاهش صدا';

  @override
  String get shortcutShuffle => 'پخش تصادفی';

  @override
  String get shortcutRepeat => 'تغییر حالت تکرار';

  @override
  String get shortcutSearch => 'جست‌وجو';

  @override
  String get shortcutBack => 'بازگشت';

  @override
  String get shortcutForward => 'جلو';

  @override
  String get shortcutImmersive => 'متن آهنگ در نمای تمام‌صفحه';

  @override
  String get shortcutImmersiveMode => 'تغییر نمای متن بین کل نمایشگر و پنجره';

  @override
  String get shortcutExitImmersive => 'خروج از نمای تمام‌صفحهٔ متن';

  @override
  String get accountTitle => 'حساب اسپاتیفای';

  @override
  String get accountSignedOutMessage => 'برای همگام‌سازی کتابخانه وارد شوید';

  @override
  String get accountSignIn => 'ورود';

  @override
  String get accountSignOut => 'خروج از حساب';

  @override
  String get accountSignOutTitle => 'از حساب خارج می‌شوید؟';

  @override
  String get accountSignOutMessage =>
      'اطلاعات ورود ذخیره‌شده و حافظهٔ موقت کتابخانه از این دستگاه پاک می‌شوند. باید دوباره وارد شوید.';

  @override
  String get accountSignOutConfirm => 'خروج از حساب';

  @override
  String get liteMode => 'حالت لایت';

  @override
  String get liteModeHint =>
      'جلوه‌ها و حرکت کمتر، حداکثر ۶۰ فریم و ۲۴ مگابایت حافظهٔ موقت تصویر. با خاموش کردن، تنظیمات قبلی برمی‌گردند.';

  @override
  String get sleepFadeHint =>
      'در ۳۰ ثانیهٔ آخر تایمر، صدا آرام‌آرام کم می‌شود.';

  @override
  String get finderHomeHint =>
      'چند کلمه از آهنگ رو بنویس، حتی اگه دقیق یادت نیست';

  @override
  String get driveMode => 'حالت رانندگی';

  @override
  String get lyricStory => 'کارت متن آهنگ';

  @override
  String get storyColor => 'تغییر رنگ کارت';

  @override
  String get storyHint => 'یک تا چهار خط انتخاب کن';

  @override
  String get storyError => 'اشتراک‌گذاری کارت انجام نشد';

  @override
  String get editHome => 'چیدمان خانه';

  @override
  String get homeShortcutsLabel => 'میان‌برها';

  @override
  String get homeFeedLabel => 'پیشنهادها';

  @override
  String get finderTitle => 'آهنگ‌یاب';

  @override
  String get finderHint =>
      'چند کلمه از آهنگ را بنویسید، حتی اگر دقیق یادتان نیست. ابتدا متن‌های اخیر و سپس پیشنهادهای اسپاتیفای را می‌بینید.';

  @override
  String get finderHit => 'تطبیق با متن‌های اخیر';

  @override
  String get finderSuggest => 'پیشنهادهای اسپاتیفای';

  @override
  String get finderLyrics => 'بخشی از شعر را بنویسید';

  @override
  String get finderError => 'ارتباط با موزیک‌یاب برقرار نشد. دوباره تلاش کنید.';

  @override
  String get finderEmpty => 'آهنگی پیدا نشد. با بخش دیگری امتحان کنید.';

  @override
  String get finderBusy => 'در حال پیدا کردن آهنگ…';

  @override
  String get sleepHoursLabel => 'ساعت';

  @override
  String get sleepMinutesLabel => 'دقیقه';

  @override
  String get sleepTimerStart => 'شروع';

  @override
  String sleepMinutesLeft(String count) {
    return '$count دقیقه مانده';
  }

  @override
  String get sleepTimer => 'زمان‌سنج خواب';

  @override
  String sleepTimerMinutes(int count) {
    return '$count دقیقه';
  }

  @override
  String get sleepTimerHour => '۱ ساعت';

  @override
  String get sleepTimerEndOfTrack => 'پایان آهنگ';

  @override
  String get sleepTimerOff => 'خاموش کردن زمان‌سنج';

  @override
  String sleepTimerRemaining(String time) {
    return '$time تا پایان زمان‌سنج خواب';
  }

  @override
  String get sleepTimerEndOfTrackActive =>
      'زمان‌سنج خواب در پایان آهنگ پخش را متوقف می‌کند';

  @override
  String toastSleepTimerSet(String label) {
    return 'زمان‌سنج خواب روی $label تنظیم شد';
  }

  @override
  String get toastSleepTimerOff => 'زمان‌سنج خواب خاموش شد';

  @override
  String shortcutOnHoveredTrack(String action) {
    return 'آهنگ زیر نشانگر، $action';
  }

  @override
  String get trackColumnTitle => 'عنوان';

  @override
  String get trackColumnArtist => 'هنرمند';

  @override
  String get trackColumnAlbum => 'آلبوم';

  @override
  String get trackColumnAddedAt => 'تاریخ افزودن';

  @override
  String get trackColumnDuration => 'مدت';

  @override
  String get trackSortBy => 'مرتب‌سازی بر اساس';

  @override
  String get trackSortCustom => 'ترتیب دلخواه';

  @override
  String get trackViewAs => 'نمایش به‌صورت';

  @override
  String get trackViewList => 'فهرست';

  @override
  String get trackViewCompact => 'فشرده';

  @override
  String get trackSearchHint => 'جست‌وجو در فهرست پخش';

  @override
  String get trackSearchClose => 'بستن جست‌وجو';

  @override
  String trackSearchNoResults(String query) {
    return '«$query» پیدا نشد';
  }

  @override
  String get addedToday => 'امروز';

  @override
  String addedDaysAgo(int count) {
    return '$count روز پیش';
  }

  @override
  String addedWeeksAgo(int count) {
    return '$count هفته پیش';
  }

  @override
  String get settingsGateway => 'دروازهٔ اسپاتیفای';

  @override
  String get settingsGatewayDescription =>
      'از طریق سرور خود به رابط‌های برنامه‌نویسی اسپاتیفای، رسانه و Connect وصل شوید. ورود با مرورگر همچنان در اسپاتیفای انجام می‌شود. تغییرات پس از ذخیره برای اتصال‌های جدید اعمال می‌شوند.';

  @override
  String get settingsGatewayUrl => 'نشانی دروازه (همراه با مسیر)';

  @override
  String get settingsGatewayUser => 'نام کاربری دروازه';

  @override
  String get settingsGatewayPassword => 'گذرواژهٔ دروازه';

  @override
  String get settingsGatewayInvalid =>
      'نشانی معتبر HTTPS با مسیر تک‌بخشی، نام کاربری و گذرواژه وارد کنید.';

  @override
  String get settingsApply => 'ذخیره';

  @override
  String get settingsCacheLocation => 'محل حافظهٔ موقت';

  @override
  String get settingsAudioCacheLocation => 'محل حافظهٔ موقت صدا';

  @override
  String get settingsArtworkCacheLocation => 'محل حافظهٔ موقت تصاویر';

  @override
  String get settingsLyricsCacheLocation => 'محل حافظهٔ موقت متن آهنگ';

  @override
  String get settingsCacheAppData => 'داده‌های برنامه (AppData)';

  @override
  String get settingsCacheApplication => 'پوشهٔ نصب یا نسخهٔ قابل حمل';

  @override
  String get settingsCacheCustom => 'پوشهٔ دلخواه';

  @override
  String get settingsClearAllCache => 'پاک کردن همهٔ حافظه‌های موقت';

  @override
  String get settingsClearAllCacheHelp =>
      'حافظهٔ موقت صدا، تصاویر، متن آهنگ و مرورگر پاک می‌شود. اطلاعات ورود، تنظیمات، کتابخانه، سابقهٔ پخش و صدای در حال استفاده یا دانلود باقی می‌مانند.';

  @override
  String get settingsCacheLocationHelp =>
      'فایل‌های موقت منتقل و پس از بررسی، نسخه‌های اولیه حذف می‌شوند. فایل‌های صوتی در حال استفاده یا دانلود پس از آزاد شدن منتقل می‌شوند. در مسیر دلخواه، فایل‌ها در زیرپوشهٔ FlutifyCache قرار می‌گیرند.';

  @override
  String settingsCacheMigrated(int files, int deferred, int failed) {
    return '$files فایل منتقل شد، $deferred مورد در حال استفاده و $failed مورد ناموفق بود';
  }

  @override
  String settingsCacheCleared(String size, int deferred, int failed) {
    return '$size فضا آزاد شد، $deferred مورد در حال استفاده و $failed مورد ناموفق بود';
  }

  @override
  String get settingsCacheLocationInvalid =>
      'امکان نوشتن در پوشه وجود ندارد یا مسیر نامعتبر است. پوشه‌ای محلی انتخاب کنید که برنامه به آن دسترسی داشته باشد.';

  @override
  String get settingsCacheLocationSaved => 'محل حافظهٔ موقت به‌روز شد';

  @override
  String get settingsCacheLocationHint => 'مسیر کامل پوشه';

  @override
  String get settingsCacheChooseDirectory => 'انتخاب پوشه';

  @override
  String get settingsCachePickerFailed =>
      'پنجرهٔ انتخاب پوشه باز نشد. دوباره امتحان کنید یا مسیر را وارد کنید.';

  @override
  String get settingsGatewayAutomatic => 'تغییر خودکار دروازه';

  @override
  String get settingsGatewayAutomaticHelp =>
      'کشور یا منطقهٔ اتصال با تنظیمات فعلی پراکسی از طریق Cloudflare هنگام راه‌اندازی، تغییر شبکه، بازگشت به برنامه و هر ۲ دقیقه بررسی می‌شود. اگر بررسی ناموفق باشد، مسیر فعلی حفظ می‌شود.';

  @override
  String get settingsGatewayDirectCountries =>
      'کشورها و مناطق مجاز برای اتصال مستقیم';

  @override
  String get settingsGatewayDirectCountriesHelp =>
      'کدهای دوحرفی را با ویرگول یا فاصله جدا کنید. اگر خالی باشد فقط CN از دروازه استفاده می‌کند و بقیه مستقیم وصل می‌شوند. اگر پر شود فقط موارد فهرست‌شده مستقیم وصل می‌شوند و بقیه از دروازه استفاده می‌کنند.';

  @override
  String get settingsGatewayCountriesInvalid =>
      'از کدهای دوحرفی کشور یا منطقه مانند US، JP و HK استفاده کنید.';

  @override
  String get settingsGatewayLookupFailed =>
      'تشخیص کشور یا منطقه ناموفق بود. مسیر فعلی حفظ می‌شود.';

  @override
  String get settingsGatewayCountryPending =>
      'در انتظار تشخیص کشور یا منطقهٔ شبکه. مسیر فعلی حفظ می‌شود.';

  @override
  String settingsGatewayCountryStatus(String country, String route) {
    return 'منطقهٔ شبکه $country · $route';
  }

  @override
  String get settingsGatewayRouteProxy => 'دروازه فعال است';

  @override
  String get settingsGatewayRouteDirect => 'اتصال مستقیم';

  @override
  String get settingsGatewayRecheck => 'بررسی دوبارهٔ کشور یا منطقه';

  @override
  String get lyricsTranslate => 'نمایش ترجمه';

  @override
  String get lyricsCancelTranslation => 'پنهان کردن ترجمه';

  @override
  String get lyricsTranslationFailed =>
      'ترجمه پیدا نشد. برای تلاش دوباره ضربه بزنید';

  @override
  String get lyricsTranslating => 'در حال جست‌وجوی ترجمه · برای لغو ضربه بزنید';

  @override
  String get settingsLyricsAutoTranslate => 'ترجمهٔ خودکار متن آهنگ';

  @override
  String get settingsLyricsAutoTranslateSubtitle =>
      'ترجمه‌های موجود با عنوان آهنگ و نام هنرمند ابتدا در QQ Music، سپس NetEase و در صورت فعال بودن منبع جایگزین، در نهایت در LRCLIB جست‌وجو می‌شوند. نتیجهٔ کامل‌تر فقط در صورتی جایگزین می‌شود که همهٔ خط‌های ترجمه‌شده را حفظ کند. خط چینی تابع زبان برنامه است.';

  @override
  String get settingsLyricsExcludeInterface => 'نادیده گرفتن زبان برنامه';

  @override
  String get settingsLyricsExcluded => 'زبان‌های دیگری که نادیده گرفته شوند';

  @override
  String get settingsLyricsExcludedHint =>
      'کدها را با ویرگول جدا کنید، مانند en،‏ ja،‏ zh-Hans (ساده) و zh-Hant (سنتی). کد zh هر دو نوع چینی را حذف می‌کند. برای پاک کردن خالی بگذارید.';

  @override
  String get settingsLyricsExcludedInvalid =>
      'کد زبان را وارد کنید، مانند en،‏ ja،‏ zh-Hans یا zh-Hant';

  @override
  String get settingsCanvas => 'Spotify Canvas';

  @override
  String get settingsCanvasSubtitle =>
      'هنگام پخش، تصویر متحرک رسمی به‌صورت تکرارشونده نمایش داده می‌شود. اگر موجود نباشد یا کاهش حرکت فعال باشد، تصویر ثابت نمایش داده می‌شود.';

  @override
  String get settingsAppleMusicArtist => 'ویدیوهای هنرمندان اپل موزیک';

  @override
  String get settingsAppleMusicArtistSubtitle =>
      'اگر ویدیوی هنرمند در اپل موزیک موجود باشد پخش می‌شود، وگرنه عکس اصلی اسپاتیفای باقی می‌ماند. نام هنرمند برای اپل فرستاده می‌شود.';

  @override
  String get settingsLanguageZhHant => '繁體中文';

  @override
  String get lyricsTranslationUnavailable => 'ترجمه‌ای به این زبان موجود نیست';

  @override
  String get settingsLanguageJa => '日本語';

  @override
  String get settingsLanguageFa => 'فارسی';

  @override
  String get homeRefresh => 'تازه‌سازی خانه';

  @override
  String get homeRefreshFailed =>
      'تازه‌سازی انجام نشد. اتصال اینترنت را بررسی و دوباره امتحان کنید.';

  @override
  String get loginTitle => 'ورود به اسپاتیفای';

  @override
  String get loginSubtitle =>
      'یک بار در صفحهٔ رسمی اسپاتیفای وارد شوید.\nبقیهٔ مراحل دریافت مجوز خودکار انجام می‌شوند.';

  @override
  String get loginTermsNotice =>
      'ورود به‌عنوان برنامهٔ رسمی با شرایط استفادهٔ اسپاتیفای مغایرت دارد. بهتر است از یک حساب فرعی استفاده کنید.';

  @override
  String get loginPasswordPrivate => 'Flutify به گذرواژهٔ شما دسترسی ندارد';

  @override
  String get loginOfficialPage => 'ورود از صفحهٔ رسمی اسپاتیفای';

  @override
  String get loginRemoteDevices =>
      'پس از ورود، اسپاتیفای را روی دستگاه‌های دیگر کنترل کنید';

  @override
  String loginSignedInAs(String name) {
    return 'با نام $name وارد شدید';
  }

  @override
  String get loginPlaybackReady => 'پخش کامل آهنگ‌ها آماده است';

  @override
  String get loginBack => 'بازگشت';

  @override
  String get loginFailed => 'ورود ناموفق بود';

  @override
  String get webLoginTitle => 'ورود از طریق وب برای پخش کامل آهنگ‌ها';

  @override
  String get webLoginCardTitle => 'پخش کامل آهنگ‌ها (ورود از طریق وب)';

  @override
  String get webLoginReady => 'آمادهٔ پخش کامل آهنگ‌ها';

  @override
  String get webLoginRequired =>
      'برای فعال کردن پخش کامل آهنگ‌ها یک بار وارد شوید';

  @override
  String get webLoginConsentHint =>
      'اگر صفحه تأیید خواست، برای تکمیل مجوز گزینهٔ «موافقم» (Agree) را انتخاب کنید. بقیهٔ مراحل خودکار انجام شده‌اند.';

  @override
  String get webLoginPreparing => 'در حال آماده‌سازی اطلاعات دسترسی به پخش…';

  @override
  String get webLoginAuthorizing => 'در حال تکمیل مجوز حساب…';

  @override
  String get webLoginFinishing => 'در حال تکمیل ورود…';

  @override
  String get webLoginBackgroundHint =>
      'وارد شدید. بقیهٔ مراحل خودکار انجام می‌شوند.';

  @override
  String get webLoginSocialHint =>
      'با گوگل یا اپل ثبت‌نام کرده‌اید؟ اینجا با ایمیل و گذرواژه وارد شوید. اگر گذرواژه ندارید، با گزینهٔ «فراموشی گذرواژه» در سایت اسپاتیفای یکی تعیین کنید.';

  @override
  String webLoginOldWebViewHint(String version) {
    return 'WebView سیستم قدیمی است (Chrome $version) و ممکن است صفحات ورود اپل و سرویس‌های دیگر کار نکنند. ابتدا در مرورگر برای اسپاتیفای گذرواژه بگذارید. اگر ایمیلتان را با اپل پنهان کرده‌اید، از نشانی ساخته‌شده توسط اپل استفاده کنید. سپس اینجا با ایمیل و گذرواژه وارد شوید. همچنین می‌توانید Android System WebView را در فروشگاه برنامه‌ها به‌روز و دوباره امتحان کنید.';
  }

  @override
  String get webLoginSignUp => 'ثبت‌نام در اسپاتیفای';

  @override
  String get webLoginBrowserFailed =>
      'صفحهٔ اسپاتیفای باز نشد. اتصال اینترنت را بررسی و دوباره امتحان کنید.';

  @override
  String get webLoginSetPassword => 'تعیین گذرواژه';

  @override
  String get manualLoginEntry => 'ورود دستی';

  @override
  String get manualLoginTitle => 'ورود دستی';

  @override
  String get manualLoginIntro =>
      'اگر صفحهٔ ورود بارگیری نمی‌شود یا گیر می‌کند، مثلاً روی پخش خودرویی با WebView قدیمی، در یک مرورگر سالم روی رایانه یا گوشی به open.spotify.com وارد شوید و کوکی sp_dc را اینجا کپی کنید.';

  @override
  String get manualLoginSteps =>
      'در Chrome یا Edge رایانه، پس از ورود به open.spotify.com کلید F12 را بزنید، مسیر ‎Application → Cookies → https://open.spotify.com‎ را باز کنید و مقدار sp_dc را کپی کنید. می‌توانید تمام رشتهٔ کوکی را هم بچسبانید تا sp_dc شناسایی شود.';

  @override
  String get manualLoginWarning =>
      'کوکی sp_dc کلید دسترسی به نشست شماست. فقط همین‌جا آن را بچسبانید و هرگز برای کسی نفرستید. خروج از حساب در آن مرورگر ممکن است آن را باطل کند.';

  @override
  String get manualLoginSpDcLabel => 'sp_dc';

  @override
  String get manualLoginSpDcHint => 'مقدار sp_dc یا کل رشتهٔ کوکی را بچسبانید';

  @override
  String get manualLoginUaLabel => 'User-Agent (اختیاری)';

  @override
  String get manualLoginUaHint =>
      'در کنسول همان مرورگر navigator.userAgent را اجرا کنید و نتیجه را کپی کنید. برای استفاده از مقدار داخلی خالی بگذارید';

  @override
  String get manualLoginSubmit => 'ورود';

  @override
  String get manualLoginInvalidSpDc =>
      'مقدار معتبر sp_dc پیدا نشد. متن چسبانده‌شده را بررسی کنید.';

  @override
  String get manualLoginInvalidUa =>
      'User-Agent باید یک خط متن با نویسه‌های ASCII باشد';

  @override
  String get manualLoginRejected =>
      'اسپاتیفای این sp_dc را نپذیرفت. شاید منقضی شده یا از حساب خارج شده باشید. آن را دوباره از مرورگر کپی کنید.';

  @override
  String manualLoginFailed(String detail) {
    return 'ورود کامل نشد. $detail';
  }

  @override
  String get webLoginPopupTitle => 'ورود';

  @override
  String get loginBrowserFallback =>
      'مرورگر باز نشد. پیوند ورود کپی شد. آن را در مرورگر بچسبانید.';

  @override
  String get loginBrowserTitle => 'ورود را در مرورگر خود تکمیل کنید';

  @override
  String get loginBrowserSubtitle =>
      'پس از ورود و تأیید دسترسی، این صفحه خودکار ادامه می‌دهد.';

  @override
  String get loginReopen => 'باز کردن دوباره';

  @override
  String get loginLinkCopied => 'پیوند ورود کپی شد';

  @override
  String get loginCopyLink => 'کپی پیوند';

  @override
  String get updatesTitle => 'به‌روزرسانی نرم‌افزار';

  @override
  String get updatesChannel => 'کانال به‌روزرسانی';

  @override
  String get updatesChannelHint =>
      'فقط نسخه‌هایی با شمارهٔ ساخت بالاتر نصب می‌شوند. تغییر کانال نسخه را به عقب برنمی‌گرداند.';

  @override
  String get updatesChannelRelease => 'انتشار پایدار';

  @override
  String get updatesChannelBeta => 'بتا';

  @override
  String get updatesChannelSelfTest => 'آزمون داخلی (ویژهٔ توسعه‌دهندگان)';

  @override
  String get updatesSelfTestWarningTitle => 'به نسخه‌های آزمون داخلی بروید؟';

  @override
  String get updatesSelfTestWarning =>
      'نسخه‌های آزمون داخلی با هر ثبت تغییر خودکار ساخته می‌شوند و هیچ بررسی‌ای روی آن‌ها انجام نشده است. ممکن است اجرا نشوند، داده‌ها را از بین ببرند یا تنظیمات را خراب کنند. برای استفادهٔ روزانه مناسب نیستند. پس از نصب، تا انتشار نسخهٔ پایدار با شمارهٔ ساخت بالاتر نمی‌توانید به کانال پایدار برگردید.';

  @override
  String get updatesSelfTestConfirm => 'توسعه‌دهنده‌ام، کانال را تغییر بده';

  @override
  String updatesBuild(int build) {
    return 'ساخت $build';
  }

  @override
  String get updatesMode => 'روش به‌روزرسانی';

  @override
  String get updatesManual => 'به‌روزرسانی دستی';

  @override
  String get updatesAutomatic => 'دانلود خودکار';

  @override
  String get updatesDisabled => 'بررسی نشود';

  @override
  String get updatesHint =>
      'نسخه‌های جدید خودکار بررسی می‌شوند. در حالت خودکار دانلود در پس‌زمینه انجام می‌شود و نصب بدون قطع پخش منتظر تأیید شما می‌ماند.';

  @override
  String get updatesCheck => 'بررسی به‌روزرسانی';

  @override
  String get updatesChecking => 'در حال بررسی به‌روزرسانی…';

  @override
  String get updatesCurrent => 'نسخهٔ فعلی';

  @override
  String get updatesUpToDate => 'برنامه به‌روز است';

  @override
  String get updatesAvailable => 'نسخهٔ جدید موجود است';

  @override
  String get updatesNotes => 'تغییرات نسخه';

  @override
  String get updatesNoNotes => 'توضیحی برای این نسخه ارائه نشده است.';

  @override
  String get updatesDownload => 'دانلود به‌روزرسانی';

  @override
  String get updatesDownloading => 'در حال دانلود و بررسی صحت فایل…';

  @override
  String get updatesReady => 'به‌روزرسانی آماده است';

  @override
  String get updatesReadyHint =>
      'به‌روزرسانی دانلود و تأیید شد. هنگام نصب، برنامه بسته می‌شود. می‌توانید بعداً از تنظیمات ادامه دهید.';

  @override
  String get updatesAndroidHint =>
      'فایل APK دانلود و تأیید شد. برای باز کردن نصب‌کنندهٔ سیستم تأیید کنید.';

  @override
  String get updatesInstall => 'راه‌اندازی دوباره و نصب';

  @override
  String get updatesInstallApk => 'نصب APK';

  @override
  String get updatesInstalling => 'در حال آماده‌سازی نصب…';

  @override
  String get updatesSkip => 'رد کردن این نسخه';

  @override
  String get updatesLater => 'بعداً';

  @override
  String get updatesPage => 'به‌روزرسانی دستی · صفحهٔ انتشار';

  @override
  String get updatesFailed =>
      'به‌روزرسانی ناموفق بود. دوباره امتحان کنید یا به صفحهٔ انتشار بروید.';

  @override
  String get updatesPermission =>
      'به Flutify اجازهٔ نصب برنامه‌های ناشناس را بدهید، سپس برگردید و دوباره «نصب APK» را بزنید.';

  @override
  String get updatesUnsupported =>
      'نصب از داخل برنامه در این سیستم‌عامل در دسترس نیست. از صفحهٔ انتشار به‌صورت دستی به‌روزرسانی کنید.';

  @override
  String get updatesDetails => 'مشاهدهٔ به‌روزرسانی';

  @override
  String get webLoginRegionChecking => 'در حال بررسی منطقهٔ شبکه…';

  @override
  String get webLoginRegionCheckingHint =>
      'پیش از بارگیری صفحهٔ ورود، منطقهٔ اتصال بررسی می‌شود تا ورود به دلیل پشتیبانی نشدن منطقه ناموفق نباشد.';

  @override
  String get webLoginRegionBlockedTitle =>
      'اتصال شبکهٔ شما از سرزمین اصلی چین است';

  @override
  String get webLoginRegionBlockedBody =>
      'اسپاتیفای در سرزمین اصلی چین در دسترس نیست و احتمالاً ورود ناموفق یا محدود می‌شود. پراکسی را روشن کنید، سروری خارج از چین انتخاب کنید و دوباره بررسی کنید.';

  @override
  String get webLoginRegionRecheck => 'بررسی دوباره';

  @override
  String get webLoginRegionForceSkip => 'ادامه بدون بررسی';

  @override
  String get webLoginRegionSkipThisRun => 'رد کردن بررسی تا اجرای بعدی';

  @override
  String get settingsAnimDebugSection => 'عیب‌یابی پویانمایی (موقت)';

  @override
  String get settingsAnimDebugFooter =>
      'این تنظیمات فقط برای اجرای فعلی است و با راه‌اندازی دوباره بازنشانی می‌شود. برای یافتن علت افت فریم، گزینه‌ها را یکی‌یکی خاموش کنید و روان شدن حرکت را بررسی کنید.';

  @override
  String get settingsAnimDebugResetAll => 'بازگرداندن همه';

  @override
  String get settingsAnimDebugAllMotion =>
      'خاموش کردن همهٔ پویانمایی‌های جابه‌جایی';

  @override
  String get settingsAnimDebugAllMotionSubtitle =>
      'مانند گزینهٔ «حذف پویانمایی» سیستم، حرکت بین صفحه‌ها و حرکت پس‌زمینه را متوقف می‌کند';

  @override
  String get settingsAnimDebugLyricsLine =>
      'خاموش کردن پویانمایی تمرکز روی خط آهنگ';

  @override
  String get settingsAnimDebugLyricsLineSubtitle =>
      'اندازه، تاری و کدری بی‌درنگ تغییر می‌کنند';

  @override
  String get settingsAnimDebugLyricsScroll =>
      'خاموش کردن پیمایش هنگام تغییر خط';

  @override
  String get settingsAnimDebugLyricsScrollSubtitle =>
      'با تغییر خط، فهرست بی‌درنگ و بدون حرکت به محل جدید می‌رود';

  @override
  String get settingsAnimDebugLyricsMask => 'خاموش کردن محوشدگی لبه‌های متن';

  @override
  String get settingsAnimDebugLyricsMaskSubtitle =>
      'ماسک سرتاسری خارج از صفحه را که برای محو کردن لبه‌های بالا و پایین استفاده می‌شود، برمی‌دارد';

  @override
  String get settingsAnimDebugGlass => 'خاموش کردن تاری پس‌زمینهٔ شیشه‌ای';

  @override
  String get settingsAnimDebugGlassSubtitle =>
      'کارت‌ها و دکمه‌های شیشه‌ای دیگر در هر فریم پشت خود را تار نمی‌کنند';

  @override
  String get settingsAnimDebugBackground => 'خاموش کردن پس‌زمینهٔ متحرک';

  @override
  String get settingsAnimDebugBackgroundSubtitle =>
      'پس‌زمینهٔ متن آهنگ روی یک تصویر ثابت می‌ماند';

  @override
  String get settingsExternalLyricsSection => 'متن آهنگ در خودرو و نوار وضعیت';

  @override
  String get settingsBluetoothLyrics => 'متن آهنگ از طریق بلوتوث';

  @override
  String get settingsBluetoothLyricsSubtitle =>
      'وقتی دستگاه صوتی بلوتوث متصل است، عنوان رسانه خط فعلی متن و بخش هنرمند و آلبوم «آهنگ - هنرمند» را نشان می‌دهد تا متن روی نمایشگر خودرو خط‌به‌خط دیده شود';

  @override
  String get bluetoothLyricsOff => 'خاموش';

  @override
  String get bluetoothLyricsCar => 'دستگاه‌های خودرو';

  @override
  String get bluetoothLyricsAll => 'همهٔ دستگاه‌ها';

  @override
  String get settingsBluetoothLyricsTranslation => 'همراه با ترجمه';

  @override
  String get settingsBluetoothLyricsTranslationSubtitle =>
      'اگر ترجمه موجود باشد، عنوان «متن اصلی / ترجمه» را نشان می‌دهد';

  @override
  String get settingsBluetoothPermission => 'اجازهٔ شناسایی دستگاه‌های بلوتوث';

  @override
  String get settingsBluetoothPermissionSubtitle =>
      'برای تشخیص دستگاه‌های خودرو مجوز «دستگاه‌های اطراف» لازم است';

  @override
  String get settingsBluetoothPermissionGrant => 'اجازه دادن';

  @override
  String get settingsBluetoothDevices => 'دستگاه‌های بلوتوث متصل';

  @override
  String get settingsBluetoothDevicesEmpty => 'دستگاه صوتی بلوتوث متصل نیست';

  @override
  String get bluetoothDeviceUnnamed => 'دستگاه بی‌نام';

  @override
  String get bluetoothDeviceCar =>
      'به‌عنوان دستگاه خودرو شناسایی شد. متن خودکار نمایش داده می‌شود';

  @override
  String get bluetoothDeviceAll =>
      'در حالت همهٔ دستگاه‌ها، متن خودکار نمایش داده می‌شود';

  @override
  String get bluetoothDeviceManual => 'متن روی این دستگاه هم نمایش داده شود';

  @override
  String get settingsFlymeLyrics => 'متن آهنگ در نوار وضعیت Flyme';

  @override
  String get settingsFlymeLyricsSubtitle =>
      'نمایش خط فعلی متن آهنگ هنگام پخش در نوار وضعیت Meizu Flyme';

  @override
  String get settingsLiveLyrics => 'اعلان زندهٔ متن آهنگ';

  @override
  String get settingsLiveLyricsSubtitle =>
      'هنگام پخش، خطی را که خوانده می‌شود در نوار وضعیت و صفحهٔ قفل نشان می‌دهد. یک اعلان دیگر اضافه می‌کند.';

  @override
  String get settingsLiveLyricsBlocked => 'هنوز مجوز ندارد';

  @override
  String get settingsLiveLyricsBlockedSubtitle =>
      'در تنظیمات سیستم، مجوز اعلان‌ها و اعلان‌های زنده را به Flutify بدهید.';

  @override
  String get settingsLockScreenLyricsSection => 'متن آهنگ در صفحهٔ قفل';

  @override
  String get settingsIslandLyrics => 'متن آهنگ در صفحهٔ قفل و Dynamic Island';

  @override
  String get settingsIslandLyricsSubtitle =>
      'خط در حال خواندن را در صفحهٔ قفل و Dynamic Island نمایش می‌دهد. پخش را وقتی برنامه باز است شروع کنید. اگر iOS اجازهٔ به‌روزرسانی در پس‌زمینه ندهد، فقط نام آهنگ و میزان پیشرفت نشان داده می‌شود.';

  @override
  String get settingsIslandLyricsBlockedSubtitle =>
      'در تنظیمات، Live Activities را برای Flutify فعال کنید.';

  @override
  String get liveLyricsChannel => 'متن زندهٔ آهنگ';

  @override
  String get audioOutputTitle => 'خروجی صدا روی این دستگاه';

  @override
  String get audioOutputSystemDefault => 'پیش‌فرض سیستم';

  @override
  String get audioOutputSelected => 'در حال پخش اینجا';

  @override
  String get audioOutputSystemSwitcher => 'انتخاب دستگاه خروجی';

  @override
  String get audioOutputSystemSwitcherSubtitle =>
      'باز کردن پنل خروجی سیستم برای بلندگوی گوشی، بلوتوث و هدفون سیمی';

  @override
  String get audioOutputSystemUnavailable =>
      'این سیستم امکان تغییر خروجی ندارد';

  @override
  String get audioOutputWebViewNote =>
      'پخش از طریق موتور مرورگر است. تغییر خروجی هنوز پشتیبانی نمی‌شود و از پیش‌فرض سیستم استفاده می‌شود';

  @override
  String playbackEngineCurrent(String engine) {
    return 'موتور پخش $engine';
  }

  @override
  String get playbackEngineLocal => 'پخش‌کنندهٔ محلی';

  @override
  String get playbackEngineWebView => 'WebView (موتور مرورگر)';

  @override
  String get playbackEngineAndroid => 'بومی اندروید';

  @override
  String get backupTitle => 'پشتیبان‌گیری از فهرست‌های پخش';

  @override
  String get backupFooter =>
      'آهنگ‌های پسندیده و فهرست‌های پخش هر حساب را مرور کنید و موارد دلخواه را به این حساب وارد کنید.';

  @override
  String get backupUnsyncedTitle => 'همگام‌سازی فهرست‌های محلی با اسپاتیفای';

  @override
  String backupUnsyncedSubtitle(int count) {
    return '$count فهرست پخش فقط روی این دستگاه است و هنوز در کتابخانهٔ حسابتان نیست';
  }

  @override
  String get backupEnable => 'فعال کردن پشتیبان‌گیری فهرست‌ها';

  @override
  String get backupEnableSubtitle =>
      'از حساب این دستگاه خودکار پشتیبان بگیرید یا برای حساب‌های دیگر از WebView جداگانه استفاده کنید';

  @override
  String get backupAutoCurrent => 'پشتیبان‌گیری خودکار از این حساب';

  @override
  String get backupAutoCurrentSubtitle =>
      'تغییرات را بی‌درنگ و پیش از پشتیبان‌گیری زمان‌بندی‌شدهٔ بعدی ذخیره کنید';

  @override
  String get backupInterval => 'فاصلهٔ پشتیبان‌گیری';

  @override
  String get backupIntervalSubtitle =>
      'برای جلوگیری از محدودیت درخواست‌های سرور، حداقل ۲۰ دقیقه';

  @override
  String backupIntervalMinutes(int minutes) {
    return '$minutes دقیقه';
  }

  @override
  String backupIntervalHours(int hours) {
    return '$hours ساعت';
  }

  @override
  String backupIntervalDays(int days) {
    return '$days روز';
  }

  @override
  String get backupAddAccount => 'افزودن حساب برای همگام‌سازی';

  @override
  String get backupAddAccountSubtitle =>
      'برای خواندن فهرست‌های ذخیره‌شده، در یک WebView جداگانه به open.spotify.com وارد شوید';

  @override
  String get backupSyncToAccount => 'همگام‌سازی فهرست‌های پشتیبان با این حساب';

  @override
  String get backupSyncToAccountSubtitle =>
      'آهنگ‌های پسندیدهٔ حساب‌های انتخاب‌شده را با این حساب ادغام و فهرست‌های پخش آن‌ها را همگام کنید';

  @override
  String get backupNow => 'پشتیبان‌گیری فوری از همهٔ حساب‌ها';

  @override
  String get backupNowSubtitle =>
      'تازه‌ترین موارد ذخیره‌شده را از همهٔ حساب‌ها بگیرید و روی دستگاه ذخیره کنید';

  @override
  String backupAccountAdded(String title, String liked, String playlists) {
    return 'از «$title» پشتیبان گرفته شد ($liked، $playlists)';
  }

  @override
  String backupAccountAddFailed(String error) {
    return 'افزودن حساب پشتیبان انجام نشد. $error';
  }

  @override
  String backupSynced(String playlists, String liked) {
    return '$playlists همگام و $liked ادغام شد';
  }

  @override
  String backupImporting(String playlists) {
    return 'در حال وارد کردن $playlists در پس‌زمینه…';
  }

  @override
  String backupImported(String playlists, String liked) {
    return '$playlists وارد و $liked ادغام شد';
  }

  @override
  String get backupSavedAll => 'فهرست‌های ذخیره‌شدهٔ همهٔ حساب‌ها';

  @override
  String backupSelectedHeader(int selected, int total) {
    return 'فهرست‌های ذخیره‌شده ($selected از $total انتخاب شده)';
  }

  @override
  String backupImportSelected(int count) {
    return 'وارد کردن موارد انتخابی ($count)';
  }

  @override
  String get backupBadgePrevious => 'قبلاً وارد شده‌اید';

  @override
  String get backupBadgeExternal => 'حساب پشتیبان خارجی';

  @override
  String get backupBadgeCurrent => 'این حساب';

  @override
  String get backupFromThisAccount => 'از این حساب';

  @override
  String get backupPublic => 'عمومی';

  @override
  String get backupNotPublic => 'غیرعمومی';

  @override
  String get backupPublicHint => 'بدون ورود باز می‌شود';

  @override
  String get backupNotPublicHint => 'برای باز کردن باید وارد شوید';

  @override
  String backupTracksNotSaved(String songs) {
    return '$songs (ذخیره نشده)';
  }

  @override
  String backupAccountTitle(String title, String badge) {
    return '$title ($badge)';
  }

  @override
  String backupAccountSubtitle(String liked, String playlists) {
    return '$liked · $playlists ذخیره شده';
  }

  @override
  String get backupIncludeInSync => 'در همگام‌سازی لحاظ شود';

  @override
  String get backupRemoveAccount => 'حذف این حساب پشتیبان';

  @override
  String get backupExitMultiSelect => 'خروج از انتخاب چندگانه';

  @override
  String get backupPickTracksImport => 'انتخاب آهنگ برای وارد کردن';

  @override
  String get backupPickTracks => 'انتخاب آهنگ برای ذخیره';

  @override
  String backupDialogImportTitle(String name) {
    return 'انتخاب آهنگ برای وارد کردن · $name';
  }

  @override
  String backupDialogPickTitle(String name) {
    return 'انتخاب آهنگ برای ذخیره · $name';
  }

  @override
  String get backupDeselectAll => 'لغو انتخاب همه';

  @override
  String backupSelectedCount(int selected, int total) {
    return '$selected از $total انتخاب شده';
  }

  @override
  String backupImportedAsPlaylist(String songs, String name) {
    return '$songs در قالب فهرست پخش «$name» وارد شد';
  }

  @override
  String backupImportAsPlaylist(int count) {
    return 'وارد کردن به‌صورت فهرست پخش ($count)';
  }

  @override
  String get backupImportAsPlaylistShort => 'وارد کردن به‌صورت فهرست پخش';

  @override
  String backupLikedMerged(String songs, int added) {
    return '$songs با آهنگ‌های پسندیده ادغام شد ($added مورد جدید)';
  }

  @override
  String backupLikedSaved(String songs, int added) {
    return '$songs ذخیره شد ($added مورد جدید)';
  }

  @override
  String backupMergeLiked(int count) {
    return 'ادغام با آهنگ‌های پسندیده ($count)';
  }

  @override
  String get backupMergeLikedShort => 'ادغام با آهنگ‌های پسندیده';

  @override
  String backupSaveSelected(int count) {
    return 'ذخیرهٔ موارد انتخابی ($count)';
  }

  @override
  String get backupLoginTitle => 'برای پشتیبان‌گیری وارد حساب اسپاتیفای شوید';

  @override
  String get playlistSyncTitle => 'همگام‌سازی فهرست‌های پخش با اسپاتیفای';

  @override
  String get playlistSyncIntro =>
      'در نسخه‌های قبلی، فهرست‌هایی که ذخیره می‌کردید، می‌ساختید یا از پشتیبان وارد می‌کردید فقط روی این دستگاه می‌ماندند و در برنامهٔ رسمی و پخش‌کنندهٔ وب دیده نمی‌شدند. فهرست‌های انتخابی در حسابتان ثبت می‌شوند. فهرست‌های دیگران به کتابخانه اضافه و فهرست‌های خودتان با همان نام دوباره ساخته می‌شوند.';

  @override
  String playlistSyncDone(int count) {
    return '$count فهرست پخش با حسابتان همگام شد.';
  }

  @override
  String playlistSyncPartial(int done, int failed) {
    return '$done مورد همگام شد و $failed مورد ناموفق بود. می‌توانید موارد ناموفق را دوباره امتحان کنید.';
  }

  @override
  String get playlistSyncAllDone =>
      'همهٔ فهرست‌های پخش از قبل با اسپاتیفای همگام شده‌اند.';

  @override
  String get playlistSyncRunning =>
      'در حال همگام‌سازی… لطفاً این صفحه را باز نگه دارید';

  @override
  String playlistSyncSelected(int count) {
    return '$count مورد انتخاب شده';
  }

  @override
  String get playlistSyncStart => 'شروع همگام‌سازی';

  @override
  String playlistSyncCreate(String songs) {
    return 'ایجاد در حساب شما ($songs)';
  }

  @override
  String get playlistSyncAdd => 'افزودن به کتابخانه';

  @override
  String get playlistSyncStateRunning => 'در حال همگام‌سازی…';

  @override
  String get playlistSyncStateDone => 'همگام شد';

  @override
  String playlistSyncStateFailed(String error) {
    return 'ناموفق بود. $error';
  }

  @override
  String playlistSyncPromptTitle(int count) {
    return '$count فهرست پخش با اسپاتیفای همگام نشده است';
  }

  @override
  String get playlistSyncPromptBody =>
      'در نسخه‌های قبلی، فهرست‌هایی که ذخیره می‌کردید، می‌ساختید یا از پشتیبان وارد می‌کردید فقط روی این دستگاه می‌ماندند و در برنامهٔ رسمی و پخش‌کنندهٔ وب دیده نمی‌شدند. اکنون ذخیره و حذف فهرست‌ها با حسابتان همگام می‌شود و می‌توانید فهرست‌های باقی‌مانده را هم همگام کنید.\n\nبعداً هم می‌توانید از «تنظیمات» به «فضای ذخیره‌سازی و پشتیبان‌گیری» و سپس «پشتیبان‌گیری از فهرست‌های پخش» بروید.';

  @override
  String get playlistSyncPromptLater => 'فعلاً نه';

  @override
  String get playlistSyncPromptGo => 'همگام‌سازی فوری';

  @override
  String get playerCanvasPlay => 'پخش Canvas';

  @override
  String get playerCanvasStop => 'توقف Canvas';

  @override
  String playlistCount(int count) {
    return '$count فهرست پخش';
  }

  @override
  String likedSongCount(int count) {
    return '$count آهنگ پسندیده';
  }

  @override
  String get authErrorSessionInvalidated =>
      'ورود شما دیگر معتبر نیست. دوباره وارد شوید.';

  @override
  String get authErrorSessionExpired =>
      'نشست شما منقضی شده است. دوباره وارد شوید.';

  @override
  String get authErrorNetwork =>
      'اتصال به اسپاتیفای ممکن نیست. شبکه یا پراکسی را بررسی کنید.';

  @override
  String authErrorFailed(String detail) {
    return 'ورود ناموفق بود. $detail';
  }

  @override
  String webLoginSaveSessionFailed(String detail) {
    return 'ذخیرهٔ نشست وب انجام نشد. $detail';
  }

  @override
  String get webLoginSessionRejected =>
      'اسپاتیفای این ورود را نپذیرفت (HTTP 401). دوباره امتحان کنید. اگر مشکل ادامه داشت، احتمالاً نشانی خروجی پراکسی یا VPN شما مسدود شده است.';

  @override
  String webLoginTlsIntercepted(String detail) {
    return 'اعتبارسنجی گواهی TLS ناموفق بود و اتصال به اسپاتیفای ممکن نیست ($detail). اگر پراکسی یا نرم‌افزار امنیتی ترافیک HTTPS را بررسی می‌کند، برای آن گواهی عمومی تنظیم یا آن را خاموش کنید.';
  }

  @override
  String webLoginTokenPending(String detail) {
    return 'هنوز توکن وب دریافت نشده است ($detail). تلاش مجدد به‌صورت خودکار انجام می‌شود.';
  }

  @override
  String get webLoginPreparationFailed =>
      'کوکی‌های WebView پاک نشدند. دوباره امتحان کنید.';

  @override
  String get radioFailed => 'رادیوی آهنگ شروع نشد. بعداً دوباره امتحان کنید.';

  @override
  String startupFailed(String stage) {
    return 'راه‌اندازی در مرحلهٔ «$stage» ناموفق بود';
  }

  @override
  String startupTimeout(String stage) {
    return 'مرحلهٔ «$stage» بیش از حد طول کشیده است. برنامه به تلاش ادامه می‌دهد و پس از پایان خودکار باز می‌شود.';
  }

  @override
  String get startupCopyHint =>
      'اطلاعات عیب‌یابی را کپی و گزارش کنید، سپس برنامه را ببندید و دوباره باز کنید.';

  @override
  String get startupCopyDiagnostics => 'کپی اطلاعات عیب‌یابی';

  @override
  String get startupRestart => 'راه‌اندازی دوباره';

  @override
  String get startupRestartHint =>
      'برای تلاش دوباره «راه‌اندازی دوباره» را بزنید. اگر مشکل باقی ماند، اطلاعات عیب‌یابی را کپی و گزارش کنید.';

  @override
  String get hyperGlassPresetLarge => 'کارت بزرگ';

  @override
  String get hyperGlassPresetPurple => 'ته‌رنگ بنفش';

  @override
  String get hyperGlassPresetBlue => 'ته‌رنگ آبی';

  @override
  String get hyperGlassPresetBionic => 'شیشهٔ بیونیک';

  @override
  String hyperGlassPreviewHint(String name) {
    return '$name · برای دیدن درخشش ناشی از شکست نور، لمس کنید و نگه دارید';
  }

  @override
  String get libraryErrorNotSignedIn =>
      'وارد نشده‌اید و همگام‌سازی با حساب اسپاتیفای ممکن نیست.';

  @override
  String libraryErrorRead(String detail) {
    return 'خواندن کتابخانه ممکن نشد. $detail';
  }

  @override
  String libraryErrorWrite(String detail) {
    return 'همگام‌سازی ناموفق بود. $detail';
  }

  @override
  String libraryErrorBadResponse(String detail) {
    return 'اسپاتیفای داده‌های غیرمنتظره‌ای فرستاد. $detail';
  }

  @override
  String libraryErrorPartial(String detail) {
    return 'فهرست پخش ساخته شد ولی افزودن آهنگ‌هایش ناموفق بود. $detail';
  }

  @override
  String libraryErrorSaveToLibrary(String detail) {
    return 'افزودن به کتابخانه ناموفق بود. $detail';
  }

  @override
  String libraryErrorCreatePlaylist(String detail) {
    return 'ساخت فهرست پخش ناموفق بود. $detail';
  }

  @override
  String libraryErrorAddNewToLibrary(String detail) {
    return 'فهرست پخش ساخته شد ولی افزودن آن به کتابخانه ناموفق بود. $detail';
  }

  @override
  String backupFailed(String detail) {
    return 'پشتیبان‌گیری ناموفق بود. $detail';
  }

  @override
  String backupAccountFailed(String title, String detail) {
    return 'پشتیبان‌گیری از «$title» انجام نشد. $detail';
  }

  @override
  String get creditsFailed =>
      'اطلاعات عوامل اثر بارگیری نشد. دوباره امتحان کنید.';

  @override
  String get lyricsShowTranslation => 'ترجمه';

  @override
  String get lyricsShowPronunciation => 'تلفظ';

  @override
  String get lyricsOptions => 'گزینه‌های متن آهنگ';

  @override
  String get lyricsSource => 'منبع متن آهنگ';

  @override
  String get lyricsSourceAuto => 'خودکار';

  @override
  String get lyricsSourceAutoSubtitle => 'طبق اولویت در تنظیمات';

  @override
  String get lyricsSourceSyllable => 'هماهنگ با واژه‌ها';

  @override
  String get lyricsSourceLine => 'هماهنگ با خط‌ها';

  @override
  String get lyricsSourceUnsynced => 'ناهماهنگ';

  @override
  String get lyricsSourceNone => 'این آهنگ متن ندارد';

  @override
  String get lyricsSourceFailed => 'بررسی ممکن نشد';

  @override
  String get lyricsSourceInUse => 'در حال استفاده';

  @override
  String get lyricsRichFeatureTitle => 'متن پیشرفته و تدریجی به سبک اپل موزیک';

  @override
  String get lyricsRichFeatureSubtitle =>
      'برجسته‌سازی تدریجی هجاها، حرکت فنری، چیدمان دونفره، هم‌خوانی و متن پیشرفته از چند منبع را فعال کنید. برای نمایش کلاسیک خاموش کنید';

  @override
  String get lyricsKaraokeTitle => 'کارائوکهٔ واژه‌به‌واژه و حرکت پیشرفته';

  @override
  String get lyricsKaraokeSubtitle =>
      'برجسته‌سازی نرم هجاها، حرکت فنری، چیدمان دونفره و هم‌خوانی را فعال کنید. برای نمایش خط‌به‌خط خاموش کنید';

  @override
  String get lyricsParticlesTitle => 'ذرات واژه‌به‌واژه';

  @override
  String get lyricsParticlesSubtitle =>
      'ذرات، حروف بخشی را که خوانده می‌شود شکل می‌دهند. فقط برای متن واژه‌به‌واژه';

  @override
  String get lyricsParticlesOff => 'خاموش';

  @override
  String get lyricsParticlesKind => 'نوع ذرات';

  @override
  String get lyricsParticlesSpecks => 'ذره‌های ریز';

  @override
  String get lyricsParticlesSnow => 'برف';

  @override
  String get lyricsParticlesStars => 'ستاره';

  @override
  String get lyricsParticlesPetals => 'گلبرگ';

  @override
  String get lyricsParticlesBubbles => 'حباب';

  @override
  String get lyricsParticlesEmbers => 'جرقه';

  @override
  String get lyricsParticlesSample => 'همراهش بخوانید';

  @override
  String get lyricsPreferRichTitle => 'اولویت با متن پیشرفتهٔ واژه‌به‌واژه';

  @override
  String get lyricsPreferRichSubtitle =>
      'اگر منبع اول فقط متن خط‌به‌خط داشت، زمان‌بندی هجاها در AMLL،‏ QQ Music،‏ NetEase و LRCLIB جست‌وجو می‌شود و متن بدون وقفه ارتقا می‌یابد';

  @override
  String get lyricsAutoPronunciationTitle => 'نمایش خودکار تلفظ';

  @override
  String get lyricsAutoPronunciationSubtitle =>
      'در صورت وجود، روماجی یا پین‌یین را خودکار نشان می‌دهد و تلفظ‌های ناموجود را از QQ Music یا NetEase می‌گیرد';

  @override
  String get lyricsAmllMirrorTitle => 'نشانی سرور جایگزین AMLL TTML';

  @override
  String get lyricsAmllMirrorHint =>
      'سرور پیش‌فرض amll-ttml-db.stevexmh.net است و در صورت خطا از GitHub استفاده می‌شود';

  @override
  String get lyricsAmllMirrorSubtitle =>
      'اگر خالی بگذارید، شناسهٔ آهنگ‌ها به سرور شخص ثالث amll-ttml-db.stevexmh.net فرستاده می‌شود که در راهنمای مخزن AMLL معرفی شده و از سرزمین اصلی چین راحت‌تر در دسترس است. در صورت خطا، مخزن GitHub استفاده می‌شود. می‌توانید پیشوند سرور دیگری یا الگوی نشانی با جای‌نگهدار trackId وارد کنید';

  @override
  String get lyricsAmllMirrorInvalid =>
      'نشانی معتبر با ‎http://‎ یا ‎https://‎ وارد کنید یا برای بازگشت به پیش‌فرض خالی بگذارید';

  @override
  String get lyricsAmllMirrorReset => 'بازگشت به پیش‌فرض';

  @override
  String get settingsLyricsCacheTtl => 'نگهداری هوشمند متن آهنگ در حافظهٔ موقت';

  @override
  String get settingsLyricsCacheTtlSubtitle =>
      'متن هر آهنگ به‌طور پیش‌فرض ذخیره می‌شود. متن آهنگ‌هایی که در این بازه پخش نشده‌اند پاک می‌شود';

  @override
  String settingsLyricsCacheTtlSubtitleWithCount(int count) {
    return 'ذخیرهٔ متن هر آهنگ و پاک‌سازی موارد پخش‌نشده · $count مورد ذخیره شده';
  }

  @override
  String settingsLyricsCacheTtlDays(int days) {
    return '$days روز';
  }

  @override
  String get settingsLyricsCacheTtlNever => 'هرگز';

  @override
  String settingsClearLyricsCacheCount(int count) {
    return 'متن $count آهنگ ذخیره شده است. پس از پاک‌سازی، متن‌ها دوباره دریافت می‌شوند';
  }

  @override
  String get onboardingSkip => 'رد کردن';

  @override
  String get onboardingNext => 'بعدی';

  @override
  String get onboardingBack => 'قبلی';

  @override
  String get onboardingStart => 'شروع';

  @override
  String onboardingStepLabel(int current, int total) {
    return 'گام $current از $total';
  }

  @override
  String get onboardingAppearanceTitle => 'ظاهر دلخواهتان را انتخاب کنید';

  @override
  String get onboardingAppearanceBody =>
      'هر زمان بخواهید می‌توانید پوسته، جنس عناصر و رنگ تأکیدی را در تنظیمات تغییر دهید. شیشه با نور ملایم جلوه‌ای مات به سبک HyperOS است و هنوز در مرحلهٔ آزمایشی است.';

  @override
  String get onboardingConnectTitle => 'Spotify Connect';

  @override
  String get onboardingConnectBody =>
      'با فعال کردن این گزینه، گوشی‌ها، رایانه‌ها و بلندگوهای متصل به همین حساب می‌توانند Flutify را ببینند، پخش را به هم منتقل کنند و یکدیگر را کنترل کنند.';

  @override
  String get onboardingConnectStatus => 'این دستگاه';

  @override
  String get onboardingConnectOnline =>
      'در فهرست دستگاه‌های دیگر شما نمایش داده می‌شود';

  @override
  String get onboardingConnectPending =>
      'در حال پیوستن به فهرست دستگاه‌ها، کمی صبر کنید';

  @override
  String get onboardingConnectOffline =>
      'فعلاً اتصال به اسپاتیفای ممکن نیست. پس از اتصال به اینترنت دوباره تلاش می‌شود';

  @override
  String get onboardingConnectSignedOut =>
      'پس از ورود، این دستگاه در فهرست دستگاه‌های دیگر شما نمایش داده می‌شود';

  @override
  String get onboardingConnectOff =>
      'خاموش است. دستگاه‌های دیگر شما این دستگاه را نمی‌بینند';

  @override
  String get onboardingPlaybackTitle => 'پخش';

  @override
  String get onboardingPlaybackBody =>
      'حالت تکرار هنگام شروع Flutify را انتخاب کنید و مشخص کنید پس از پایان فهرست، پخش آهنگ‌های مشابه ادامه پیدا کند یا نه.';

  @override
  String get onboardingLyricsTitle => 'متن آهنگ';

  @override
  String get onboardingLyricsBody =>
      'متن پیشرفته به سبک اپل موزیک، واژه‌ها را تک‌تک برجسته می‌کند و چیدمان دونفره دارد. این قابلیت به‌طور پیش‌فرض خاموش است و می‌توانید اینجا روشنش کنید. تراز، اندازهٔ متن و ترتیب منابع را هم می‌توانید انتخاب کنید.';

  @override
  String get onboardingDeviceTitle => 'روی این دستگاه';

  @override
  String get onboardingDeviceBody =>
      'این امکانات فقط روی این دستگاه در دسترس‌اند. اگر به آن‌ها نیاز ندارید، به مرحلهٔ بعد بروید.';

  @override
  String get onboardingDoneTitle => 'همه‌چیز آماده است';

  @override
  String get onboardingDoneBody =>
      'همهٔ این گزینه‌ها را می‌توانید در تنظیمات تغییر دهید. برای دیدن دوبارهٔ راهنما از «تنظیمات» به «راه‌اندازی» و سپس «راهنمای شروع» بروید.';

  @override
  String get settingsOnboarding => 'راهنمای شروع';

  @override
  String get settingsOnboardingSubtitle =>
      'مرور دوبارهٔ راهنمای راه‌اندازی اولیه';

  @override
  String get superScreenTitle => 'نمای بزرگ متن آهنگ';

  @override
  String get superScreenIntro =>
      'متن تمام صفحه را می‌پوشاند. در رایانه به‌صورت تمام‌صفحه و در گوشی به‌صورت افقی نمایش داده می‌شود.';

  @override
  String get superScreenOpen => 'باز کردن نمای بزرگ متن آهنگ';

  @override
  String get superScreenExit => 'بستن نمای بزرگ متن آهنگ';

  @override
  String get superScreenKeepOthers =>
      'بستن در اینجا و ادامه در نمایشگرهای دیگر';

  @override
  String get superScreenAdjust => 'تنظیم';

  @override
  String get superScreenRotate => 'گوشی را افقی بگیرید';

  @override
  String get superScreenHelpExit =>
      'برای خروج، لمس کنید و نگه دارید یا دو بار دکمهٔ بازگشت را بزنید';

  @override
  String get superScreenHelpExitRear => 'برای خروج، لمس کنید و نگه دارید';

  @override
  String get superScreenHelpExitDesktop =>
      'برای خروج Esc را بزنید، راست‌کلیک کنید یا لمس کنید و نگه دارید';

  @override
  String get superScreenHelpPause => 'برای مکث دو بار ضربه بزنید';

  @override
  String superScreenHelpPauseKeys(String keys) {
    return 'برای مکث دوبار کلیک کنید یا $keys را بزنید';
  }

  @override
  String get superScreenHelpSkip =>
      'برای آهنگ بعدی به چپ و برای قبلی به راست بکشید';

  @override
  String superScreenHelpSkipKeys(String keys) {
    return 'برای آهنگ بعدی به چپ و برای قبلی به راست بکشید یا از $keys استفاده کنید';
  }

  @override
  String get superScreenHelpAgain =>
      'برای نمایش دوبارهٔ این راهنما در گوشهٔ صفحه، یک بار ضربه بزنید';

  @override
  String get superScreenBackAgain => 'برای خروج دوباره دکمهٔ بازگشت را بزنید';

  @override
  String get superScreenEnter => 'شروع';

  @override
  String get superScreenGuideSkip => 'دیگر نشان نده';

  @override
  String get superScreenReveal => 'نمایش واژه‌ها هنگام خوانده شدن';

  @override
  String get superScreenRevealSubtitle =>
      'واژه‌هایی که هنوز خوانده نشده‌اند و خط بعدی پنهان می‌مانند. فقط برای متن واژه‌به‌واژه';

  @override
  String get superScreenShowGuide => 'نمایش کنترل‌ها پیش از باز کردن';

  @override
  String get superScreenOpenApp =>
      'در Flutify آهنگی پخش کنید تا متن آن اینجا نمایش داده شود';

  @override
  String get superScreenMinimal => 'ساده';

  @override
  String get superScreenMinimalSubtitle =>
      'فقط خط فعلی نمایش داده می‌شود و همهٔ خط‌های پایین پنهان می‌مانند';

  @override
  String get superScreenShowPrevious => 'خط قبلی';

  @override
  String get superScreenShowNext => 'خط بعدی';

  @override
  String get superScreenShowTranslation => 'ترجمه';

  @override
  String get superScreenShowTranslationSubtitle =>
      'ابتدا «ترجمهٔ متن آهنگ توسط کاربران» را در تنظیمات متن آهنگ روشن کنید';

  @override
  String get superScreenShowCover => 'جلد';

  @override
  String get superScreenShowTitle => 'عنوان و هنرمند';

  @override
  String get superScreenShowProgress => 'نوار پیشرفت';

  @override
  String get superScreenShowClock => 'ساعت';

  @override
  String get superScreenFontScale => 'اندازهٔ متن';

  @override
  String get superScreenWeight => 'ضخامت قلم';

  @override
  String get superScreenWeightRegular => 'معمولی';

  @override
  String get superScreenWeightBold => 'پررنگ';

  @override
  String get superScreenAlign => 'تراز';

  @override
  String get superScreenAlignLeft => 'چپ';

  @override
  String get superScreenAlignCenter => 'وسط';

  @override
  String get superScreenAlignRight => 'راست';

  @override
  String get superScreenTextColor => 'رنگ متن';

  @override
  String get superScreenTextColorWhite => 'سفید';

  @override
  String get superScreenTextColorCover => 'جلد';

  @override
  String get superScreenTextColorAccent => 'رنگ تأکیدی';

  @override
  String get superScreenBackground => 'پس‌زمینه';

  @override
  String get superScreenBackgroundFlow => 'جلد متحرک';

  @override
  String get superScreenBackgroundColor => 'رنگ جلد';

  @override
  String get superScreenBackgroundBlack => 'مشکی';

  @override
  String get superScreenDim => 'تیره کردن پس‌زمینه';

  @override
  String get superScreenMargin => 'حاشیه';

  @override
  String get superScreenAnimation => 'تغییر خط';

  @override
  String get superScreenAnimationSlide => 'لغزش';

  @override
  String get superScreenAnimationScale => 'بزرگ‌نمایی';

  @override
  String get superScreenAnimationFade => 'محو شدن';

  @override
  String get superScreenAnimationNone => 'هیچ‌کدام';

  @override
  String get superScreenLead => 'زمان‌بندی متن آهنگ';

  @override
  String get superScreenLeadSubtitle =>
      'مقدار مثبت برای نمایش زودتر و منفی برای نمایش دیرتر است';

  @override
  String get superScreenDisplays => 'نمایشگرهای دیگر';

  @override
  String get superScreenDisplaysSubtitle =>
      'برای نمایش متن روی نمایشگر دیگر، آن را روشن کنید';

  @override
  String get superScreenNoDisplays => 'نمایشگر دیگری پیدا نشد';

  @override
  String superScreenDisplayNumber(int number) {
    return 'نمایشگر $number';
  }

  @override
  String get superScreenDisplayRear => 'نمایشگر پشتی';

  @override
  String get superScreenDisplayRefused =>
      'سیستم اجازهٔ استفاده از این نمایشگر را نداد';

  @override
  String get superScreenRearInset => 'حاشیهٔ چپ نمایشگر پشتی';

  @override
  String get superScreenRearInsetSubtitle =>
      'از هم‌پوشانی با دوربین‌ها جلوگیری می‌کند';

  @override
  String get superScreenRearNote =>
      'پیش از قفل کردن گوشی، نمایشگر پشتی را روشن کنید. اگر ساعت سیستم دوباره ظاهر شد، با باز کردن Flutify متن آهنگ را دوباره می‌بینید.';

  @override
  String get superScreenReset => 'بازنشانی به پیش‌فرض‌ها';

  @override
  String get superScreenStop => 'بستن نمای بزرگ متن آهنگ';

  @override
  String superScreenOnDisplay(String name) {
    return 'نمای بزرگ متن آهنگ روی $name فعال است';
  }

  @override
  String get superScreenNewDisplayTitle =>
      'نمای بزرگ متن آهنگ روی نمایشگر جدید باز شود؟';

  @override
  String superScreenNewDisplayBody(String name) {
    return '$name به‌تازگی وصل شده است. متن آهنگ تمام آن نمایشگر را می‌پوشاند و این صفحه برای کارهای دیگر آزاد می‌ماند.';
  }

  @override
  String get superScreenNewDisplayStart => 'شروع';

  @override
  String get superScreenNewDisplayNever => 'دیگر نپرس';

  @override
  String get superScreenAskNewDisplay => 'پرسیدن هنگام اتصال نمایشگر';

  @override
  String get superScreenAskNewDisplaySubtitle =>
      'پیشنهاد می‌دهد نمای بزرگ متن آهنگ روی آن نمایشگر باز شود';

  @override
  String get superScreenDisplaysDesktop =>
      'اکنون و در اجرای بعدی، متن فقط روی نمایشگرهای فعال دیده می‌شود و این صفحه برای کارهای دیگر آزاد می‌ماند. برای خروج، در نمایشگر دیگر Esc را بزنید، راست‌کلیک کنید یا لمس کنید و نگه دارید. اینجا هم می‌توانید دکمهٔ تلویزیون را بزنید. برای استفادهٔ دوباره از این نمایشگر، گزینه را خاموش کنید.';

  @override
  String get settingsOhosSection => 'ویژهٔ HarmonyOS';

  @override
  String get settingsOhosFooter =>
      'فقط قابلیت‌هایی که این دستگاه پشتیبانی می‌کند نمایش داده می‌شوند.';

  @override
  String get ohosHoldingHand => 'هماهنگی با دست نگه‌دارندهٔ گوشی';

  @override
  String get ohosHoldingHandSubtitle =>
      'وقتی گوشی در دست چپ شماست، دکمه‌های پخش به سمت چپ می‌روند';

  @override
  String get ohosDesktopLyrics => 'متن شناور سیستم';

  @override
  String get ohosDesktopLyricsSubtitle =>
      'متن آهنگ روی برنامه‌های دیگر شناور می‌شود. اگر آن را بستید، برای نمایش دوباره این گزینه را خاموش و روشن کنید';

  @override
  String get ohosControlCenterLyrics => 'متن آهنگ در کنترل‌های پخش';

  @override
  String get ohosControlCenterLyricsSubtitle =>
      'نمایش متن آهنگ در کنترل‌های پخش سیستم';

  @override
  String get ohosStandLyrics => 'متن آهنگ در حالت ایستاده';

  @override
  String get ohosStandLyricsSubtitle =>
      'هنگام پخش موسیقی، گوشی را ایستاده قرار دهید تا نمای بزرگ متن باز شود. برای بستن، گوشی را بردارید';

  @override
  String get ohosContinuation => 'ادامه در دستگاه دیگر';

  @override
  String get ohosContinuationSubtitle =>
      'با همان حساب هواوی، پخش را از همین نقطه روی تبلت، رایانه یا گوشی ادامه دهید';

  @override
  String ohosContinued(String track) {
    return 'ادامهٔ پخش «$track»';
  }

  @override
  String get networkStatus => 'وضعیت شبکه';

  @override
  String get networkOffline =>
      'آفلاین هستید. وای‌فای یا دادهٔ همراه را بررسی کنید.';

  @override
  String get networkUnknown => 'نوع شبکه نامشخص است';

  @override
  String get networkOther => 'اتصال دیگر';

  @override
  String get networkMobile => 'دادهٔ همراه';

  @override
  String get networkWifi => 'وای‌فای';

  @override
  String get networkAuto => 'آزمایش خودکار اتصال';

  @override
  String get networkAutoHint =>
      'زمان پاسخ اسپاتیفای را هنگام اجرا و تغییر شبکه می‌سنجد.';

  @override
  String get networkTimeout =>
      'زمان انتظار تمام شد. پراکسی را بررسی یا شبکه را عوض کنید.';

  @override
  String get networkCertificate =>
      'گواهی معتبر نیست. ساعت دستگاه و امنیت شبکه را بررسی کنید.';

  @override
  String get networkAuthentication =>
      'نام کاربری و گذرواژهٔ پراکسی را بررسی کنید.';

  @override
  String get networkUnreachable =>
      'اتصال برقرار نشد. DNS، نشانی و درگاه پراکسی را بررسی کنید.';

  @override
  String get networkService =>
      'اسپاتیفای در دسترس نیست. مسیر اتصال را بررسی کنید یا بعداً امتحان کنید.';

  @override
  String get networkSaver => 'کاهش مصرف اینترنت';

  @override
  String get networkSaverHint =>
      'کمترین کیفیت موجود برای پخش وب را انتخاب می‌کند و پیش‌بارگیری آهنگ بعدی، Canvas و ویدیوهای هنرمندان را متوقف می‌کند.';

  @override
  String get networkQuality => 'کیفیت پخش وب برای آهنگ‌های بعدی';

  @override
  String get networkLow => 'اقتصادی';

  @override
  String get networkHigh => 'بالاترین کیفیت موجود';

  @override
  String get networkProfiles => 'پراکسی‌های HTTP ذخیره‌شده';

  @override
  String get networkHint =>
      'تا ۸ پراکسی مطمئن بدون رمز به شکل میزبان و درگاه اضافه کنید. مقایسه بر اساس زمان پاسخ اسپاتیفای است.';

  @override
  String get networkBlocked =>
      'برای جابه‌جایی، دروازه و تغییر خودکار آن باید خاموش باشند و نام کاربری و رمز پراکسی خالی باشند.';

  @override
  String get networkBest => 'آزمایش و انتخاب سریع‌ترین پراکسی';

  @override
  String get networkInvalid => 'نشانی نامعتبر یا تکراری است';

  @override
  String get networkFailed => 'بدون پاسخ';

  @override
  String get networkUse =>
      'هنگام اجرا و تغییر شبکه، از بین پراکسی‌های ذخیره‌شده سریع‌ترین را انتخاب کن';
}
