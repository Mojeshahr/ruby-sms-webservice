#!/usr/bin/env ruby
# frozen_string_literal: true

# campaign/search - جست‌وجوی کمپین‌های API.
#
# از جدید به قدیم، با فیلتر عنوان، یادداشت، وضعیت یا زمان ایجاد جست‌وجو کنید.
# صفحه‌بندی از ۱ شروع می‌شود؛ اندازه صفحه را سرور تعیین می‌کند.
#
# جز کتابخانه استاندارد روبی به چیزی وابسته نیست. کپی کنید و در پروژه خودتان اجرا کنید.
#
#   PAYAM_RESAN_API_KEY=... ruby examples/v4/campaign-search.rb
#

# docs:start
require "json"
require "net/http"
require "uri"

payload = {
  "apiKey" => ENV.fetch("PAYAM_RESAN_API_KEY"),
  "titleContains" => nil,
  "noteContains" => nil,
  "state" => nil,
  "createdFrom" => nil,
  "createdTo" => nil,
  "page" => 1
}

# فیلترهای زمانی به وقت تهران، بدون Z یا offset هستند.
uri = URI("https://www.payam-resan.com/uapi/v4/campaign/search")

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
response["result"]["items"].each do |campaign|
  puts "#{campaign['campaignId']}: #{campaign['title']} — #{campaign['statusTitle']}"
end
# برای صفحه بعد page را زیاد کنید؛ از totalPages جلوتر نروید.
# docs:end
