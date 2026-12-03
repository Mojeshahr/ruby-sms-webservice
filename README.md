<div align="center">

<a href="https://payam-resan.com">
  <img src=".github/assets/logo.svg" width="64" height="64" alt="پیام رسان">
</a>

<h1>نمونه‌کدهای Ruby وب‌سرویس پیام رسان</h1>

اتصال به وب‌سرویس <a href="https://payam-resan.com"><b>پنل پیامکی پیام رسان</b></a> با Ruby<br>
یک فایل قابل اجرا به‌ازای هر متد سرویس، بدون هیچ وابستگی

[![API](https://img.shields.io/badge/API-V3%20%26%20V4-0a7cbd)](https://payam-resan.com)
[![Ruby](https://img.shields.io/badge/Ruby-3.0%2B-cc342d)](https://ruby-lang.org)
[![Dependencies](https://img.shields.io/badge/dependencies-none-2ea44f)](#شروع-سریع-نسخه-۳)
[![License](https://img.shields.io/badge/license-MIT-6e7781)](LICENSE)

<b>فارسی</b> · <a href="README.en.md">English</a>

</div>

<sub>دنبال زبان دیگری هستید؟ همین نمونه‌ها برای زبان‌های دیگر هم در
[github.com/Mojeshahr](https://github.com/Mojeshahr) هست.</sub>

---

## شروع سریع نسخه ۳

```bash
git clone https://github.com/Mojeshahr/ruby-sms-webservice.git
cd ruby-sms-webservice
cp .env.example .env
```

فایل `.env` را باز کنید و کلید و خط فرستنده‌تان را از پنل کاربری بگذارید:

```ini
PAYAM_RESAN_API_KEY=123456-XXXXXXXXXXXXXXX
PAYAM_RESAN_SENDER=30004040
```

بخش پایه نشانی در `URI` هر نمونه نسخه ۳ برابر
`https://www.payam-resan.com/api/V3` نوشته شده است. برای آزمون بدون ارسال
پیامک و مصرف اعتبار، همین نشانی را در نمونه به
`https://www.payam-resan.com/api/V3SandBox` تغییر دهید و مسیر متد را نگه دارید.

نمونه‌ها فایل `.env` را خودکار نمی‌خوانند؛ مقدارها را پیش از اجرا در همان
ترمینال وارد محیط کنید:

```bash
set -a
. ./.env
set +a
```

اول اتصال را بیازمایید. این متد چیزی ارسال نمی‌کند و اعتباری مصرف نمی‌کند:

```bash
ruby examples/v3/account-info.rb
```

اگر اعتبار و خطوط فعالتان را دید، اتصال برقرار است. پیش از اجرای فرمان زیر،
گیرندگان و متن نمونه را تغییر دهید؛ این فرمان با نشانی محیط عملیاتی پیام واقعی
می‌فرستد و اعتبار مصرف می‌کند:

```bash
ruby examples/v3/send.rb
```

**نیازمندی:** Ruby نسخه ۳.۰ یا بالاتر، فقط با کتابخانه‌های استاندارد `net/http`، `json` و `uri`. نیازی به `Gemfile`، نصب gem یا `bundle install` نیست.

---

همه نمونه‌ها هدر اختیاری `source-app: fsc-ruby` را می‌فرستند. این هدر نام
برنامه را در گزارش درخواست‌ها مشخص می‌کند و جایگزین کلید API نیست.
متد `TokenList` در محیط آزمایشی نسخه ۳ پیاده شده و قالب‌های ساختگی برمی‌گرداند.
داده‌های محیط آزمایشی نسخه ۳ ساختگی هستند و هر کلیدی پذیرفته می‌شود؛ موفقیت در آن،
اعتبار کلید یا موجودی واقعی حساب را تأیید نمی‌کند.

---

## کدام متد نسخه ۳ را انتخاب کنم

<div dir="rtl">

| اگر… | این متد |
|---|---|
| فقط می‌خواهید سریع یک پیامک بفرستید | `Send` |
| متن یکسان به چند نفر، با پی‌گیری وضعیت | `SendBulk` |
| متن متفاوت برای هر گیرنده | `SendMultiple` |
| رمز یک‌بارمصرف یا هر قالب تأییدشده | `SendTokenSingle` |
| ارسال قالب با مقادیر جداشده با نقطه‌ویرگول | `SendTokenSingleConcatParam` |
| یک قالب برای چند نفر با مقادیر متفاوت | `SendTokenMulti` |

</div>

برای ارسال متن در محیط عملیاتی، `SendBulk` کلید را از نشانی بیرون
می‌برد و برای هر گیرنده شناسه پی‌گیری اختصاصی می‌پذیرد.

---

## متدهای نسخه ۳

<div dir="rtl">

| نمونه | متد سرویس | کار |
|---|---|---|
| [account-info.rb](examples/v3/account-info.rb) | `AccountInfo` | اعتبار و خطوط فعال |
| [send.rb](examples/v3/send.rb) | `Send` | یک متن به یک یا چند شماره، با GET |
| [send-bulk.rb](examples/v3/send-bulk.rb) | `SendBulk` | یک متن به چند گیرنده، با شناسه پی‌گیری |
| [send-multiple.rb](examples/v3/send-multiple.rb) | `SendMultiple` | متن متفاوت برای هر گیرنده |
| [send-token-single.rb](examples/v3/send-token-single.rb) | `SendTokenSingle` | ارسال قالب به یک شماره |
| [send-token-single-get.rb](examples/v3/send-token-single-get.rb) | `SendTokenSingle` | همان، با GET |
| [send-token-single-concat-param.rb](examples/v3/send-token-single-concat-param.rb) | `SendTokenSingleConcatParam` | ارسال قالب با پارامترها در یک رشته |
| [send-token-single-concat-param-get.rb](examples/v3/send-token-single-concat-param-get.rb) | `SendTokenSingleConcatParam` | همان، با GET |
| [send-token-multi.rb](examples/v3/send-token-multi.rb) | `SendTokenMulti` | یک قالب، چند گیرنده |
| [token-list.rb](examples/v3/token-list.rb) | `TokenList` | فهرست قالب‌ها و وضعیت تأییدشان |
| [status-by-id.rb](examples/v3/status-by-id.rb) | `StatusById` | وضعیت با شناسه سامانه |
| [status-by-user-trace-id.rb](examples/v3/status-by-user-trace-id.rb) | `StatusByUserTraceId` | وضعیت با شناسه خودتان |
| [get-inbox.rb](examples/v3/get-inbox.rb) | `GetInbox` | پیامک‌های رسیده به خطوط شما |

</div>

هر نمونه کامل و مستقل است و جز کتابخانه استاندارد Ruby به چیزی وابسته نیست. همین
فایل‌ها در [مستندات](https://docs.payam-resan.com) هم دیده می‌شوند.

در متد `SendTokenSingleConcatParam` به‌جای فیلدهای `p1` تا `p10`، مقدارهای قالب
به ترتیب جای‌گاه در یک رشته `p` با جداکننده `;` فرستاده می‌شوند. نمونه‌های این متد
برای قالب `postcode`، مقدار `BARCODE-AAA;شیراز` را برای جای‌گاه‌های `{1}` و `{2}` می‌فرستند.

---

## نمونه‌های نسخه ۴

این ۲۶ نمونه مستقل در [examples/v4/](examples/v4/) متدهای نسخه ۴ را پوشش می‌دهند.
نمونه‌های نسخه ۳ نیز در کنار آن‌ها باقی می‌مانند. نشانی پایه در هر
نمونه نسخه ۴ مستقیماً `https://www.payam-resan.com/uapi/v4` و بدون اسلش پایانی است.
پس از واردکردن متغیرهای محیطی به روش بالا، پیش از ارسال، کلید و اتصال را با این
عملیات فقط‌خواندنی بررسی کنید:

```bash
ruby examples/v4/get-account-info.rb
```

برای متدهای قالب، متغیر `PAYAM_RESAN_TEMPLATE_KEY` را با کلید قالب تأییدشده از
متد `GetToken` پر کنید. برای تغییر مخاطبان، مقدار `PAYAM_RESAN_GROUP_ID` شناسه
گروه موجود دفترچه تلفن و برای نهایی‌سازی یا گزارش کمپین، مقدار
متغیر `PAYAM_RESAN_CAMPAIGN_ID` شناسه کمپین است. این تنظیمات اختیاری در
فایل [.env.example](.env.example) آمده‌اند. پیش از اجرای عملیاتی، گیرندگان و
مقدارهای نمونه را متناسب با پروژه تغییر دهید؛ عملیات دفترچه تلفن اطلاعات حساب را
تغییر می‌دهند و عملیات ارسال، نهایی‌سازی و ثبت کمپین می‌توانند پیام بفرستند و اعتبار مصرف کنند.

### متدهای نسخه ۴

<div dir="rtl">

| نمونه | روش HTTP و مسیر | کار |
|---|---|---|
| [get-account-info.rb](examples/v4/get-account-info.rb) | `POST /GetAccountInfo` | اعتبار و خطوط مجاز |
| [send.rb](examples/v4/send.rb) | `POST /Send` | یک متن به گیرندگان با شناسه پی‌گیری |
| [send-bulk.rb](examples/v4/send-bulk.rb) | `POST /SendBulk` | یک متن به چند گیرنده |
| [send-multiple.rb](examples/v4/send-multiple.rb) | `POST /SendMultiple` | متن متفاوت برای هر گیرنده |
| [send-otp.rb](examples/v4/send-otp.rb) | `POST /SendOtp` | کد پیامکی ۴ تا ۸ رقمی بدون قالب اختصاصی |
| [send-voice-otp.rb](examples/v4/send-voice-otp.rb) | `POST /SendVoiceOtp` | کد ۴ تا ۸ رقمی با تماس صوتی؛ شماره ثابت هم پذیرفته می‌شود |
| [send-token-multi.rb](examples/v4/send-token-multi.rb) | `POST /SendTokenMulti` | یک قالب تأییدشده برای چند گیرنده |
| [send-token-single.rb](examples/v4/send-token-single.rb) | `POST /SendTokenSingle` | قالب با پارامترهای جداگانه |
| [send-token-single-get.rb](examples/v4/send-token-single-get.rb) | `GET /SendTokenSingle` | همان، با پارامترهای نشانی |
| [send-token-single-concat-param.rb](examples/v4/send-token-single-concat-param.rb) | `POST /SendTokenSingleConcatParam` | قالب با پارامترهای جداشده با نقطه‌ویرگول |
| [send-token-single-concat-param-get.rb](examples/v4/send-token-single-concat-param-get.rb) | `GET /SendTokenSingleConcatParam` | همان، با پارامترهای نشانی |
| [get-token.rb](examples/v4/get-token.rb) | `POST /GetToken` | فهرست قالب‌ها و وضعیت تأیید؛ توکن ورود تولید نمی‌کند |
| [status-by-id.rb](examples/v4/status-by-id.rb) | `POST /StatusById` | وضعیت تحویل با شناسه پیام‌ها |
| [status-by-user-trace-id.rb](examples/v4/status-by-user-trace-id.rb) | `POST /StatusByUserTraceId` | وضعیت تحویل با شناسه‌های پی‌گیری شما |
| [get-inbox.rb](examples/v4/get-inbox.rb) | `POST /GetInbox` | پیام‌های خوانده‌نشده؛ پیام‌های برگشتی خوانده‌شده می‌شوند |
| [phonebook-groups.rb](examples/v4/phonebook-groups.rb) | `POST /phonebook/groups` | فهرست گروه‌های دفترچه تلفن |
| [phonebook-group.rb](examples/v4/phonebook-group.rb) | `POST /phonebook/group` | ساخت گروه |
| [phonebook-group-with-contacts.rb](examples/v4/phonebook-group-with-contacts.rb) | `POST /phonebook/group-with-contacts` | ساخت گروه همراه مخاطبان |
| [phonebook-contacts.rb](examples/v4/phonebook-contacts.rb) | `POST /phonebook/contacts` | افزودن یا ویرایش مخاطبان گروه |
| [phonebook-contacts-remove.rb](examples/v4/phonebook-contacts-remove.rb) | `POST /phonebook/contacts/remove` | حذف مخاطبان گروه |
| [campaign-draft.rb](examples/v4/campaign-draft.rb) | `POST /campaign/draft` | پیش‌نویس و برآورد هزینه بدون ارسال |
| [campaign-draft-finalize.rb](examples/v4/campaign-draft-finalize.rb) | `POST /campaign/draft/finalize` | نهایی‌سازی پیش‌نویس برای ارسال |
| [campaign-submit.rb](examples/v4/campaign-submit.rb) | `POST /campaign/submit` | ساخت و نهایی‌سازی کمپین در یک درخواست |
| [campaign-get.rb](examples/v4/campaign-get.rb) | `POST /campaign/get` | پیشرفت و هزینه کمپین |
| [campaign-search.rb](examples/v4/campaign-search.rb) | `POST /campaign/search` | جست‌وجوی صفحه‌به‌صفحه کمپین‌ها |
| [campaign-recipients.rb](examples/v4/campaign-recipients.rb) | `POST /campaign/recipients` | گیرندگان و وضعیت آن‌ها، صفحه‌به‌صفحه |

</div>

در نسخه ۴، هر دو متد `Send` و `SendBulk` از POST و ساختار درخواست و پاسخ
یکسان استفاده می‌کنند. هر دو چند گیرنده با شناسه پی‌گیری جداگانه می‌پذیرند.

مخاطبان دفترچه تلفن با `mobile` شناسایی می‌شوند. متد `phonebook/contacts`
اطلاعات شماره موجود را ویرایش یا شماره تازه را اضافه می‌کند؛ برای تغییر خود شماره،
مخاطب تازه را اضافه و شماره قدیمی را حذف کنید. پیش از حذف، موفقیت افزودن را
بررسی کنید. متد `phonebook/groups` فقط اطلاعات گروه و تعداد مخاطبان را برمی‌گرداند؛
جزئیات مخاطبان از طریق API نسخه ۴ قابل فهرست‌کردن نیست.

**نام و نوع فیلدهای نسخه ۴ مهم است.** بدنه JSON در POST از `apiKey`،
`templateKey`، `destination`، فیلدهای `p1` تا `p10` یا `p` استفاده می‌کند؛ دو روش
ارسال با GET از `ApiKey`، `TemplateKey`، `Destination`، فیلدهای `P1` تا `P10` یا
`P` استفاده می‌کنند. برای نرفتن اطلاعات محرمانه در نشانی، POST را ترجیح بدهید.
پاسخ JSON را با `JSON.parse` به هش تبدیل و معتبر بودنش را پیش از خواندن
`success`، `errorCode`، `error`، `moreInfo` و `result` بررسی کنید. دریافت HTTP `200` به‌تنهایی موفقیت
نیست؛ پاسخ HTTP `429` و دیگر خطاهای HTTP ممکن است این پاکت را نداشته باشند.
کد خطای API برابر `20` با نام `OtpApiLimitReached` یعنی سهمیه مجزای روزانه یا
شبانه OTP حساب تمام شده است؛ این خطا با محدودیت نرخ درخواست HTTP `429` تفاوت دارد.

شناسه پیام، پی‌گیری، گروه و کمپین را در تمام مسیر رشته نگه دارید؛ آرایه‌های
`ids` و `userTraceIds` در درخواست وضعیت هم رشته می‌گیرند. هرجا ورودی
`userTraceId` وجود دارد آن را بفرستید و پس از نتیجه نامعلوم، پیش از ارسال مجدد
با `StatusByUserTraceId` استعلام کنید. دو متد قالب تکی ورودی شناسه پی‌گیری ندارند؛
متد `SendTokenMulti` برای هر گیرنده آن را می‌پذیرد. مقدار `status` قالب:
`1` در انتظار، `2` تأییدشده، `3` ردشده و `4` رد قطعی است. فیلد فرستنده پیام
ورودی `from` است؛ نسخه ۳ از `Form` استفاده می‌کند. پیام‌های برگشتی را در کار
پس‌زمینه ذخیره کنید، چون `GetInbox` آن‌ها را خوانده‌شده می‌کند.

زمان‌های نسخه ۴ به وقت محلی تهران (`UTC+03:30`) و بدون `Z` یا offset هستند.
برای فیلدهای `date-time-local` از `YYYY-MM-DDTHH:mm:ss` با بخش اعشاری اختیاری
ثانیه استفاده کنید؛ قالب فیلد `time` پیام ورودی `yyyy-MM-dd HH:mm:ss` است.
مقدار `sendTime: null` در کمپین یعنی ارسال فوری. شکست نهایی‌سازی، پیش‌نویس را
نگه می‌دارد؛ شکست `campaign/submit` آن را حذف می‌کند. جست‌وجو و گیرندگان کمپین
از `page: 1` تا `totalPages` با فیلدهای `items` و `totalCount` صفحه‌بندی می‌شوند؛
اندازه صفحه را سرور تعیین می‌کند. دریافت گیرندگان را پس از `recipientsSeeded: true`
انجام دهید. وضعیت گیرنده کمپین جدول کد جداگانه‌ای از وضعیت تحویل پیام دارد.
مبلغ‌ها به ریال هستند؛ مقدار `reducedCredit` مبلغ کسرشده منهای مبلغ برگشتی است.
زمان `createdAt` کمپین، زمان ساخت است، نه زمان درخواستی `sendTime`.
خالی بودن `scheduledAt` پاسخ را به معنی ارسال فوری نگیرید؛ وضعیت کمپین را
بررسی کنید. پایان پردازش به معنی تحویل به همه گیرندگان نیست؛ وضعیت هر گیرنده را
ببینید. جست‌وجوی کمپین، کمپین‌های ساخته‌شده با API را فهرست می‌کند، نه لزوماً
همه کمپین‌های ساخته‌شده در پنل حساب.

### آزمون نسخه ۴ بدون ارسال عملیاتی

از نمونه دلخواه نسخه ۴ یک کپی بگیرید و فقط بخش پایه نشانی `URI` آن را به
`https://www.payam-resan.com/uapi/v4/sandbox` تغییر دهید و مسیر متد را نگه دارید.
متغیرهای محیطی لازم برای همان نمونه را تنظیم و صادر کنید، سپس کپی را با Ruby
اجرا کنید. نمونه اصلی با نشانی محیط عملیاتی را تغییر ندهید.

محیط sandbox پیام واقعی نمی‌فرستد و اعتباری کم نمی‌کند. متد `SendMultiple`
در این محیط پشتیبانی نمی‌شود؛ دریافت HTTP `404` یا `405` موفقیت آزمون نیست.
دیگر پاسخ‌های ناموفق HTTP یا پاکت پاسخ نامعتبر یا خالی، شکست آزمون محسوب
می‌شوند. آزمون sandbox کلید، مجوز یا تحویل پیام در محیط عملیاتی را ثابت نمی‌کند.

---

## استفاده از نمونه‌های نسخه ۳ در پروژه خودتان

هر نمونه مستقل اجرا می‌شود. دو راه دارید.

### ۱. نمونه را کپی کنید

نمونه‌ها عمداً به هیچ چیز این مخزن وابسته نیستند، پس کپی‌کردن فایل داخل پروژه
شما کافی است. فقط دو متغیر محیطی را تعریف کنید:

```bash
export PAYAM_RESAN_API_KEY='123456-XXXXXXXXXXXXXXX'
export PAYAM_RESAN_SENDER='30004040'
```

### ۲. فقط شکل درخواست را بردارید

اگر پروژه‌تان از HTTParty استفاده می‌کند، بدنه درخواست و بررسی پاسخ را بردارید.
خود نمونه‌های مستقل فقط از `net/http` استفاده می‌کنند:

```ruby
response = HTTParty.post(
  "https://www.payam-resan.com/api/V3/SendBulk",
  headers: {
    "Content-Type" => "application/json; charset=utf-8",
    "source-app" => "fsc-ruby"
  },
  body: JSON.generate(
    "ApiKey" => ENV.fetch("PAYAM_RESAN_API_KEY"),
    "Sender" => ENV.fetch("PAYAM_RESAN_SENDER").to_i,
    "Text" => "سفارش شما ثبت شد.",
    "Recipients" => [{ "Destination" => 9121112222, "UserTraceId" => 1001 }]
  )
).parsed_response

unless response.is_a?(Hash) && [true, false].include?(response["Success"])
  raise "ساختار پاسخ وب‌سرویس معتبر نیست."
end

unless response["Success"]
  raise "پیامک ارسال نشد: #{response['Error']} (کد #{response['ErrorCode']})"
end
```

اگر روزی gem نصب‌شدنی منتشر شود، مخزن جداگانه‌ای خواهد داشت. این نمونه‌های
مستقل همچنان باقی می‌مانند.

---

## چند نکته نسخه ۳ که وقت‌تان را می‌خرد

> [!IMPORTANT]
> دریافت HTTP `200` به‌تنهایی موفقیت نیست؛ پاسخ معمول می‌تواند در `Success`
> ناموفق باشد و علت را در `ErrorCode` و `Error` برگرداند. پاسخ HTTP `429` و
> دیگر خطاها ممکن است پاکت معمول را نداشته باشند؛ پیش از خواندن فیلدها، JSON را
> اعتبارسنجی کنید.

> [!WARNING]
> متن پیامک را خودتان url-encode نکنید. `URI.encode_www_form` این کار را یک بار
> انجام می‌دهد؛ اگر پیش از آن هم `URI.encode_www_form_component` بزنید، گیرنده به‌جای متن فارسی
> `%D8%A7%D8%B3%D8%AA` می‌بیند.

**شماره گیرنده بدون صفر ابتدایی.** `9121112222` یا با کد کشور
`989121112222`. حداکثر ۹۹ گیرنده در هر درخواست.

**وضعیت پیامک بلافاصله نهایی نیست.** از `0` (در صف سامانه) شروع می‌شود و تا
`4` (تحویل به گوشی) چند مرحله جلو می‌رود. بین ارسال و استعلام چند دقیقه فاصله
بدهید.

کلید را با `ENV.fetch` بخوانید تا نبود متغیر پیش از درخواست مشخص شود.
هرجا ورودی `UserTraceId` وجود دارد، برای هر گیرنده شناسه یکتا بفرستید. پس از
timeout یا خطای `100`، پیش از ارسال مجدد با `StatusByUserTraceId` استعلام کنید.
وضعیت `8` یعنی شناسه پیدا نشد. متدهای قالب تکی ورودی شناسه پی‌گیری ندارند؛
برای پی‌گیری، `SendTokenMulti` را با یک گیرنده به کار ببرید.

متد `GetInbox` نسخه ۳ را در کار پس‌زمینه اجرا و نتیجه را بلافاصله ذخیره کنید؛
هر فراخوانی پیام‌های برگشتی را برای همیشه حذف می‌کند. فیلد فرستنده `Form` است.
نسخه ۴ از `from` استفاده می‌کند و پیام‌های برگشتی را خوانده‌شده می‌کند.

خطای DNS، TLS، timeout و JSON نامعتبر در این اسکریپت‌ها استثنا ایجاد می‌کند.
در برنامه، این خطاها را جدا از پاسخ ناموفق API مدیریت کنید.

---

## امنیت کلید

> [!CAUTION]
> کلید API یک راز است، مثل رمز عبور. هر کسی که داشته باشد می‌تواند از اعتبار
> شما پیامک بفرستد.

- در کد ننویسیدش. در `.env` بگذارید که در `.gitignore` هست.
- در جاوااسکریپت سمت مرورگر یا در اپلیکیشن موبایل کامپایل‌شده نگذاریدش.
- برای ارسال، متدهای `POST` را ترجیح بدهید. در `GET` کلید داخل نشانی می‌رود و
  در لاگ وب‌سرور، تاریخچه مرورگر و هدر `Referer` ثبت می‌شود.
- اگر جایی لو رفت، از پنل باطلش کنید و کلید تازه بگیرید.

---

## ساختار

<div dir="rtl">

| مسیر | چیست |
|---|---|
| `examples/v3/` | یک نمونه مستقل به‌ازای هر عملیات سرویس |
| `examples/v4/` | ۲۶ نمونه مستقل عملیات نسخه ۴ |
| `.env.example` | نمونه متغیرهای محیطی |

</div>

پوشه‌های نسخه‌دار، نمونه‌های نسخه ۳ و ۴ را جدا نگه می‌دارند.

---

## مستندات و پشتیبانی

راهنمای کامل وب‌سرویس در [docs.payam-resan.com](https://docs.payam-resan.com)
است. توصیف ماشین‌خوان OpenAPI هم در
[sms-webservice-spec](https://github.com/Mojeshahr/sms-webservice-spec).

سؤال یا خطایی هست؟ [issue باز کنید](https://github.com/Mojeshahr/ruby-sms-webservice/issues)
یا با [پشتیبانی](https://payam-resan.com) تماس بگیرید.

## مجوز

منتشرشده با مجوز MIT. متن کامل در [`LICENSE`](LICENSE).

<br>
<div align="center">
  <sub>
    <img src=".github/assets/logo.svg" width="16" height="16" alt="" align="top">
    &nbsp;<b>پنل پیامکی پیام رسان - موج شهر</b>&nbsp;
    <picture>
      <source media="(prefers-color-scheme: dark)" srcset=".github/assets/mojeshahr-dark.svg">
      <img src=".github/assets/mojeshahr-light.svg" width="16" height="16" alt="" align="top">
    </picture>
  </sub>
  <br>
  <sub>
    <a href="https://payam-resan.com">payam-resan.com</a>
    &nbsp;·&nbsp;
    <a href="https://mojeshahr.ir">mojeshahr.ir</a>
  </sub>
</div>
