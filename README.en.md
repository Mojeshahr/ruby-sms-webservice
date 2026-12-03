<div align="center">

<a href="https://payam-resan.com">
  <img src=".github/assets/logo.svg" width="64" height="64" alt="Payam Resan">
</a>

<h1>Ruby examples for the Payam Resan SMS web service</h1>

Connect to the <a href="https://payam-resan.com"><b>Payam Resan SMS panel</b></a> from Ruby<br>
one runnable file per API method, no dependencies

[![API](https://img.shields.io/badge/API-V3%20%26%20V4-0a7cbd)](https://payam-resan.com)
[![Ruby](https://img.shields.io/badge/Ruby-3.0%2B-cc342d)](https://ruby-lang.org)
[![Dependencies](https://img.shields.io/badge/dependencies-none-2ea44f)](#quick-start-v3)
[![License](https://img.shields.io/badge/license-MIT-6e7781)](LICENSE)

<a href="README.md">فارسی</a> · <b>English</b>

</div>

<sub>Looking for another language? The same examples exist for the other
languages at [github.com/Mojeshahr](https://github.com/Mojeshahr).</sub>

---

## Quick start (V3)

```bash
git clone https://github.com/Mojeshahr/ruby-sms-webservice.git
cd ruby-sms-webservice
cp .env.example .env
```

Open `.env` and put in the API key and sender line from your account panel:

```ini
PAYAM_RESAN_API_KEY=123456-XXXXXXXXXXXXXXX
PAYAM_RESAN_SENDER=30004040
```

Each V3 example uses a full `URI` with the base
`https://www.payam-resan.com/api/V3`. To test without sending SMS or spending
credit, replace that base with `https://www.payam-resan.com/api/V3SandBox`,
keeping the operation path.

The examples do not load `.env` automatically. Export its values in the same
terminal before running an example:

```bash
set -a
. ./.env
set +a
```

Test the connection first. This method sends nothing and costs no credit:

```bash
ruby examples/v3/account-info.rb
```

If it prints your balance and active sender lines, the connection works.
Before running the following command, replace the example's sample recipients
and text: it sends real messages and spends credit at the production URL.

```bash
ruby examples/v3/send.rb
```

**Requires** Ruby 3.0 or later. Only the standard libraries `net/http`, `json`
and `uri` are used; no `Gemfile`, gems or `bundle install`.

---

All examples send the optional `source-app: fsc-ruby` header. It identifies
this repository in request logs and does not replace the API key.
`TokenList` is supported in the V3 sandbox and returns simulated templates.
V3 sandbox data is simulated and any key is accepted; sandbox success does not
verify your production key or account balance.

---

## Which V3 method do I want

| If you want to… | Use |
|---|---|
| just send one message, quickly | `Send` |
| send the same text to several people and track each one | `SendBulk` |
| send a different text to each recipient | `SendMultiple` |
| send a one-time password or any approved template | `SendTokenSingle` |
| send a template with semicolon-separated values | `SendTokenSingleConcatParam` |
| send one template to several people with different values | `SendTokenMulti` |

For sending text in production, `SendBulk` keeps the API key out
of the URL and accepts your own tracking id for every recipient.

---

## The V3 methods

| Example | Service method | What it does |
|---|---|---|
| [account-info.rb](examples/v3/account-info.rb) | `AccountInfo` | Balance and active sender lines |
| [send.rb](examples/v3/send.rb) | `Send` | One text to one or more numbers, over GET |
| [send-bulk.rb](examples/v3/send-bulk.rb) | `SendBulk` | One text to many recipients, with tracking ids |
| [send-multiple.rb](examples/v3/send-multiple.rb) | `SendMultiple` | A different text per recipient |
| [send-token-single.rb](examples/v3/send-token-single.rb) | `SendTokenSingle` | Send a template to one number |
| [send-token-single-get.rb](examples/v3/send-token-single-get.rb) | `SendTokenSingle` | The same, over GET |
| [send-token-single-concat-param.rb](examples/v3/send-token-single-concat-param.rb) | `SendTokenSingleConcatParam` | Send a template with its parameters in one string |
| [send-token-single-concat-param-get.rb](examples/v3/send-token-single-concat-param-get.rb) | `SendTokenSingleConcatParam` | The same, over GET |
| [send-token-multi.rb](examples/v3/send-token-multi.rb) | `SendTokenMulti` | One template, many recipients |
| [token-list.rb](examples/v3/token-list.rb) | `TokenList` | Your templates and their approval status |
| [status-by-id.rb](examples/v3/status-by-id.rb) | `StatusById` | Delivery status by the service's id |
| [status-by-user-trace-id.rb](examples/v3/status-by-user-trace-id.rb) | `StatusByUserTraceId` | Delivery status by your own id |
| [get-inbox.rb](examples/v3/get-inbox.rb) | `GetInbox` | Messages people sent to your lines |

`SendTokenSingleConcatParam` sends the template values in one `p` string,
separated by `;` in placeholder order, instead of individual `p1` to `p10`
fields. The examples use `BARCODE-AAA;شیراز` for placeholders `{1}` and `{2}`
of the `postcode` template.

---

## V4 examples

The 26 standalone examples in [examples/v4/](examples/v4/) cover the V4 API.
V3 examples remain available alongside them. Each V4 example uses the production
base URL `https://www.payam-resan.com/uapi/v4`. After exporting your environment
variables as above, check your key and connection with this read-only operation
before sending:

```bash
ruby examples/v4/get-account-info.rb
```

For template operations, set `PAYAM_RESAN_TEMPLATE_KEY` to an approved template key
from `GetToken`. Set `PAYAM_RESAN_GROUP_ID` to an existing phonebook group id for
contact changes, and `PAYAM_RESAN_CAMPAIGN_ID` to a campaign id for finalization or
reports. These optional settings are listed in [.env.example](.env.example).
Adapt each example's sample recipients and values before running it in production;
phonebook operations change account data, and send/finalize/submit operations can
send messages and spend credit.

### The V4 methods

| Example | HTTP and path | What it does |
|---|---|---|
| [get-account-info.rb](examples/v4/get-account-info.rb) | `POST /GetAccountInfo` | Balance and allowed sender lines |
| [send.rb](examples/v4/send.rb) | `POST /Send` | One text to recipients with tracking ids |
| [send-bulk.rb](examples/v4/send-bulk.rb) | `POST /SendBulk` | One text to many recipients |
| [send-multiple.rb](examples/v4/send-multiple.rb) | `POST /SendMultiple` | A different text per recipient |
| [send-otp.rb](examples/v4/send-otp.rb) | `POST /SendOtp` | A 4–8 digit SMS code without a dedicated template |
| [send-voice-otp.rb](examples/v4/send-voice-otp.rb) | `POST /SendVoiceOtp` | A 4–8 digit code by voice; also accepts landlines |
| [send-token-multi.rb](examples/v4/send-token-multi.rb) | `POST /SendTokenMulti` | One approved template to several recipients |
| [send-token-single.rb](examples/v4/send-token-single.rb) | `POST /SendTokenSingle` | A template with individual parameters |
| [send-token-single-get.rb](examples/v4/send-token-single-get.rb) | `GET /SendTokenSingle` | The same, with query parameters |
| [send-token-single-concat-param.rb](examples/v4/send-token-single-concat-param.rb) | `POST /SendTokenSingleConcatParam` | A template with semicolon-separated parameters |
| [send-token-single-concat-param-get.rb](examples/v4/send-token-single-concat-param-get.rb) | `GET /SendTokenSingleConcatParam` | The same, with query parameters |
| [get-token.rb](examples/v4/get-token.rb) | `POST /GetToken` | Templates and approval statuses; does not generate a login token |
| [status-by-id.rb](examples/v4/status-by-id.rb) | `POST /StatusById` | Delivery status by message ids |
| [status-by-user-trace-id.rb](examples/v4/status-by-user-trace-id.rb) | `POST /StatusByUserTraceId` | Delivery status by your tracking ids |
| [get-inbox.rb](examples/v4/get-inbox.rb) | `POST /GetInbox` | Unread messages; returned messages are marked read |
| [phonebook-groups.rb](examples/v4/phonebook-groups.rb) | `POST /phonebook/groups` | List phonebook groups |
| [phonebook-group.rb](examples/v4/phonebook-group.rb) | `POST /phonebook/group` | Create a group |
| [phonebook-group-with-contacts.rb](examples/v4/phonebook-group-with-contacts.rb) | `POST /phonebook/group-with-contacts` | Create a group with contacts |
| [phonebook-contacts.rb](examples/v4/phonebook-contacts.rb) | `POST /phonebook/contacts` | Add or update group contacts |
| [phonebook-contacts-remove.rb](examples/v4/phonebook-contacts-remove.rb) | `POST /phonebook/contacts/remove` | Remove group contacts |
| [campaign-draft.rb](examples/v4/campaign-draft.rb) | `POST /campaign/draft` | Create a draft and cost estimate without sending |
| [campaign-draft-finalize.rb](examples/v4/campaign-draft-finalize.rb) | `POST /campaign/draft/finalize` | Finalize a draft for sending |
| [campaign-submit.rb](examples/v4/campaign-submit.rb) | `POST /campaign/submit` | Create and finalize a campaign in one request |
| [campaign-get.rb](examples/v4/campaign-get.rb) | `POST /campaign/get` | Campaign progress and costs |
| [campaign-search.rb](examples/v4/campaign-search.rb) | `POST /campaign/search` | Search campaigns, one page at a time |
| [campaign-recipients.rb](examples/v4/campaign-recipients.rb) | `POST /campaign/recipients` | Campaign recipients and their statuses, one page at a time |

In V4, `Send` and `SendBulk` both use POST and the same request and response
formats. Both accept multiple recipients with individual tracking ids.

Phonebook contacts are matched by `mobile`. `phonebook/contacts` updates an
existing number's details or adds a new number; replacing the number itself
requires adding the new contact and removing the old one. Check that the addition
succeeded before removing the old contact. `phonebook/groups` returns group
metadata and counts; contact details cannot be listed through the V4 API.

**V4 field names and types matter.** POST JSON uses `apiKey`, `templateKey`,
`destination`, `p1`–`p10` or `p`; the two GET variants use `ApiKey`, `TemplateKey`,
`Destination`, `P1`–`P10` or `P`. Prefer POST to keep secrets out of URLs.
Parse JSON with `JSON.parse` and validate the response hash before reading
`success`, `errorCode`, `error`, `moreInfo` and `result`. HTTP `200` alone does
not mean success; HTTP `429` and other HTTP errors may lack that envelope. API error `20`
(`OtpApiLimitReached`) means the account's separate daily/nightly OTP quota is
exhausted; it is different from HTTP `429` request throttling.

Keep message, tracking, group and campaign ids as strings throughout, including
the `ids` and `userTraceIds` arrays in status requests. Use `userTraceId` where
supported and check `StatusByUserTraceId` after an uncertain outcome before
resending. The two single-template methods have no tracking-id input;
`SendTokenMulti` accepts one for each recipient. Template `status` values are
`1` pending, `2` approved, `3` rejected and `4` permanently rejected. The inbox
sender field is `from` (V3 uses `Form`); persist returned messages in a background
job because `GetInbox` marks them read.

V4 timestamps are Tehran local time (`UTC+03:30`) without `Z` or an offset.
Use `YYYY-MM-DDTHH:mm:ss` with optional fractional seconds for `date-time-local`
fields; inbox `time` uses `yyyy-MM-dd HH:mm:ss`. Campaign `sendTime: null` means
send immediately. A failed draft finalization retains the draft; a failed
`campaign/submit` deletes it. Campaign search and recipients use `page: 1`
through `totalPages`, returning `items` and `totalCount`; the server sets page
size. Wait for `recipientsSeeded: true` before requesting recipients. Campaign
recipient statuses have their own code table, separate from delivery statuses.
Amounts are in rials; `reducedCredit` is deducted credit minus refunded credit.
Campaign `createdAt` is the creation time, not the requested `sendTime`.
Do not infer immediate sending from a missing response `scheduledAt`; check the
campaign status. Completed processing does not mean every recipient received
the message; inspect recipient statuses. Campaign search lists API-created
campaigns, not necessarily all campaigns created in the account panel.

### V4 checks without production sends

Copy the selected V4 example and replace the base portion of its `URI` with
`https://www.payam-resan.com/uapi/v4/sandbox`, keeping the operation path. Export
the environment variables required by that example, then run the copy with Ruby.
Keep the original production example unchanged.

The sandbox sends no real messages and spends no credit. `SendMultiple` is not
supported there; HTTP `404` or `405` is not a passing test. Other unsuccessful
HTTP responses or missing/invalid response envelopes are failures. Sandbox
checks do not verify the production key, permissions or delivery.

---

## Using the V3 examples in your own project

Each example runs on its own. You have two options.

### 1. Copy the example

Every example is deliberately free of any dependency on this repository, so
copying the file into your project is enough. Define two environment variables
and it runs:

```bash
export PAYAM_RESAN_API_KEY='123456-XXXXXXXXXXXXXXX'
export PAYAM_RESAN_SENDER='30004040'
```

### 2. Take only the request shape

If your project already uses HTTParty, take the request body and response check.
The standalone examples themselves use only `net/http`:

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
    "Text" => "Your order has been registered.",
    "Recipients" => [{ "Destination" => 9121112222, "UserTraceId" => 1001 }]
  )
).parsed_response

unless response.is_a?(Hash) && [true, false].include?(response["Success"])
  raise "Invalid web service response"
end

unless response["Success"]
  raise "SMS not sent: #{response['Error']} (code #{response['ErrorCode']})"
end
```

If an installable gem is published one day it will live in its own repository.
These standalone examples will remain available.

---

## V3 things that will save you time

> [!IMPORTANT]
> HTTP `200` alone does not prove success: a normal response can report failure
> through `Success`, with details in `ErrorCode` and `Error`. HTTP `429` and
> other errors may lack the usual envelope; validate JSON before reading fields.

> [!WARNING]
> Do not url-encode the message text yourself. `URI.encode_www_form` already does
> it once; encode it beforehand as well and the recipient sees
> `%D8%A7%D8%B3%D8%AA` instead of readable text.

**Recipient numbers carry no leading zero.** Use `9121112222`, or
`989121112222` with the country code. Up to 99 recipients per request.

**Delivery status is not final immediately.** It starts at `0` (queued in the
system) and moves through several steps to `4` (delivered to the handset).
Leave a few minutes between sending and asking.

Read secrets with `ENV.fetch` so a missing variable fails before a request.
Use a unique `UserTraceId` for each recipient where supported. After a timeout
or error `100`, query `StatusByUserTraceId` before resending. Status `8` means
the id was not found. The single-template methods have no tracking-id input;
use `SendTokenMulti` with one recipient when tracking is required.

Run V3 `GetInbox` in a background job and persist its result immediately:
each call permanently removes the messages it returns. Its sender field is
`Form`. V4 uses `from` and marks returned messages as read.

DNS, TLS, timeout and invalid JSON errors raise exceptions in these scripts.
In an application, handle them separately from an API failure response.

---

## Keeping the key safe

> [!CAUTION]
> The API key is a secret, like a password. Anyone who has it can spend your
> credit.

- Never write it in code. Put it in `.env`, which is listed in `.gitignore`.
- Never ship it in browser JavaScript or in a compiled mobile app.
- Prefer the `POST` methods for sending. With `GET`, the key travels inside the
  URL and is recorded in web server logs, browser history and the `Referer`
  header.
- If it leaks, revoke it in the panel and issue a new one.

---

## Layout

| Path | What it is |
|---|---|
| `examples/v3/` | One self-contained example per service operation |
| `examples/v4/` | 26 self-contained V4 operation examples |
| `.env.example` | A template for the environment variables |

Versioned directories keep V3 and V4 examples separate.

---

## Documentation and support

The full guide to the web service is at
[docs.payam-resan.com](https://docs.payam-resan.com), and the machine-readable
OpenAPI description is in
[sms-webservice-spec](https://github.com/Mojeshahr/sms-webservice-spec).

Question or bug? [Open an issue](https://github.com/Mojeshahr/ruby-sms-webservice/issues)
or contact [support](https://payam-resan.com).

## License

Released under the MIT license. Full text in [`LICENSE`](LICENSE).

<br>
<div align="center">
  <sub>
    <img src=".github/assets/logo.svg" width="16" height="16" alt="" align="top">
    &nbsp;<b>Payam Resan SMS Panel - Moje Shahr</b>&nbsp;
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
