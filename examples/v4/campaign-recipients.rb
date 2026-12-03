#!/usr/bin/env ruby
# frozen_string_literal: true

# campaign/recipients - گیرندگان و وضعیت هر کدام.
#
# پس از recipientsSeeded برابر true در campaign/get این متد را اجرا کنید.
# وضعیت گیرنده کمپین با StatusById فرق دارد؛ null یعنی هنوز ارسال نشده است.
#
# جز کتابخانه استاندارد روبی به چیزی وابسته نیست. کپی کنید و در پروژه خودتان اجرا کنید.
#
#   PAYAM_RESAN_API_KEY=... ruby examples/v4/campaign-recipients.rb
#

# docs:start
require "json"
require "net/http"
require "uri"

payload = {
  "apiKey" => ENV.fetch("PAYAM_RESAN_API_KEY"),
  "campaignId" => ENV.fetch("PAYAM_RESAN_CAMPAIGN_ID"),
  "page" => 1
}

uri = URI("https://www.payam-resan.com/uapi/v4/campaign/recipients")

answer = Net::HTTP.start(uri.host, uri.port, use_ssl: true, open_timeout: 30, read_timeout: 30) do |http|
  http.post(uri.path, JSON.generate(payload), "Content-Type" => "application/json; charset=utf-8", "source-app" => "fsc-ruby")
end

response = JSON.parse(answer.body)

unless response.is_a?(Hash) && [true, false].include?(response["success"]) &&
       %w[errorCode error moreInfo result].all? { |key| response.key?(key) }
  abort("ساختار پاسخ وب‌سرویس معتبر نیست.")
end

unless response["success"]
  warn("جزئیات: #{response['moreInfo']}") unless response["moreInfo"].nil?
  abort("ناموفق. کد #{response['errorCode']}: #{response['error']}")
end

unless response["result"].is_a?(Hash)
  abort("ساختار پاسخ وب‌سرویس معتبر نیست.")
end

puts "صفحه #{response['result']['page']} از #{response['result']['totalPages']}، کل: #{response['result']['totalCount']}"
response["result"]["items"].each do |recipient|
  status = recipient["status"].nil? ? "هنوز ارسال نشده" : recipient["status"].to_s
  puts "#{recipient['mobile']}: #{status} — #{recipient['statusTitle']}، #{recipient['reducedCredit']} ریال"
  puts "زمان ارسال: #{recipient['sentAt'] || 'ثبت نشده'}"
end
# برای صفحه بعد page را زیاد کنید؛ از totalPages جلوتر نروید.
# docs:end
