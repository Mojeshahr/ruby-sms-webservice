# Contributing

Maintainer notes for this repository: the rules that keep the examples
consistent with the other language repositories and with the documentation site.

If you came here to integrate the service into your own project, read
`AGENTS.md` instead. This file is about changing the examples, not using them.

## Rule one: no dependencies, and no Gemfile either

An example runs with a stock Ruby and nothing else: `net/http` and `json` are
both in the standard library, so there is no `httparty`, no `faraday`, and no
`bundle install`. A reader copies the file into their project and it works. The
moment a gem is needed, the example stops being an example and becomes a
project.

There is deliberately no `Gemfile` and no gemspec. Each file is a plain script
that runs with

```bash
ruby examples/v3/send-bulk.rb
```

The same rule rules out helpers from this repository. There is no shared client
module here and there should not be one: a method defined in `utils/` means
nothing to somebody reading the file on the documentation site.

## Rule two: string keys on both sides

Request hashes use `"ApiKey" => …`, not the `ApiKey:` symbol shorthand. The
service is case-sensitive about its PascalCase names, and `JSON.parse` hands
back string keys anyway, so both halves of every example read the same way. A
file that builds with symbols and reads with strings teaches a mismatch.
V4 POST fields use camelCase (`"apiKey"`); its two template GET variants use
`"ApiKey"`, `"TemplateKey"`, `"Destination"`, and `"P1"`–`"P10"` or `"P"`.

`JSON.generate` emits UTF-8 as-is, so Persian text goes out readable rather
than as `\uXXXX` escapes. Nothing here needs a re-encoding pass on top of it.

## Rule three: the examples are the documentation

Each file carries `# docs:start` and `# docs:end`. The region between them is
lifted verbatim into the method's page on docs.payam-resan.com, so it is read by
people who have never seen this repository.

Two consequences:

- **Full-line comments are stripped** when the region is lifted. Anything the
  reader must see has to be code. The `Success` check is an `unless`, not a
  note.
- The file name matches the reference page slug exactly: `send-bulk.rb`,
  `status-by-user-trace-id.rb`. A path with two variants gets two files, the
  plain name for `POST` and a `-get` suffix for `GET`.

The API reference is available at [docs.payam-resan.com](https://docs.payam-resan.com).

## Rule four: validate the response and check its success flag

All V3 and V4 operations document `200`, `429` and `default` responses.
HTTP `200` alone does not prove success; other HTTP responses may lack the
normal JSON envelope. `JSON.parse` raises on invalid JSON. Validate the hash
and boolean flag before reading the result:

```ruby
unless response.is_a?(Hash) && [true, false].include?(response["Success"])
  abort("ساختار پاسخ وب‌سرویس معتبر نیست.")
end

unless response["Success"]
  abort("ناموفق. کد #{response['ErrorCode']}: #{response['Error']}")
end
```

`abort` writes to stderr and exits `1`, which is what a reader wants when the
file is run from a shell.

V4 uses `success`, `errorCode`, `error`, `moreInfo` and `result`. Check the
envelope keys and the result's documented array/object type. Preserve the
existing `Net::HTTP.start`, TLS, 30-second timeouts and `ENV.fetch` patterns;
do not introduce a shared client or dependencies. Transport and JSON errors
continue to raise rather than being mistaken for API failures.

Every request includes the optional `source-app: fsc-ruby` header, including
GET requests. Keep it out of the JSON body and query string. It identifies
the example application and is not authentication.

## Rule five: a version is a folder

A new service version means a new `examples/v<n>/`. No file inside an existing
version folder is moved or renamed; older versions still have users.

## Secrets

The key comes from `PAYAM_RESAN_API_KEY` in the environment, read with
`ENV.fetch` so a missing variable fails loudly instead of sending `nil`. No key,
no real phone number and no customer name goes into a file here, not even a dead
one. Example numbers are `9121112222` upward and the example key is
`123456-XXXXXXXXXXXXXXX`.

## Layout

| Path | What it holds |
|---|---|
| `examples/v3/` | one self-contained file per service operation |
| `examples/v4/` | 26 self-contained operation files, including two GET variants |
| `.env.example` | the environment variables the examples read |

## V4 contract

- Use `https://www.payam-resan.com/uapi/v4` and the exact operation path;
  phonebook and campaign paths are lowercase. `Send` and `SendBulk` both use
  POST with the same request and response schemas.
- Keep message, tracking, group and campaign ids as strings, including status
  request arrays. Sender and destination numbers remain integers.
- The V4 inbox sender field is `from`; V3 uses `Form`. Persist V4 inbox
  messages in a background job because returned messages are marked read.
- API error `20` is V4's daily/nightly OTP quota; HTTP `429` is request
  throttling. Do not copy V3's error-code meanings into V4.
- Times are Tehran local time (`UTC+03:30`) without `Z` or an offset.
  `sendTime: null` means immediate sending. Campaign pages start at `1`;
  wait for `recipientsSeeded: true` before querying campaign recipients.
  Their status codes differ from delivery status codes.

## Before every commit

```bash
for f in examples/v3/*.rb examples/v4/*.rb; do ruby -c "$f" || exit 1; done
```

For live checks, copy the selected example and replace the base portion of its
URI with `https://www.payam-resan.com/api/V3SandBox` for V3 or
`https://www.payam-resan.com/uapi/v4/sandbox` for V4. Keep production URLs in
the original examples. V3 `TokenList` returns simulated templates; V4
`SendMultiple` is unsupported in the sandbox. HTTP `404`/`405` is not a passing
test. Sandbox success does not validate production keys, permissions or delivery.

## Git

Semantic messages, `type(scope): subject`, with no explanatory body and no
attribution trailer. Commits here are authored as Payam Resan.
