#!/usr/bin/env ruby
# frozen_string_literal: true

# campaign/draft - ساخت پیش‌نویس و برآورد هزینه.
#
# این متد چیزی ارسال نمی‌کند؛ برای ارسال باید پیش‌نویس را نهایی کنید.
# canAfford و readyToSubmit و issues را پیش از نهایی‌سازی بررسی کنید.
#
# جز کتابخانه استاندارد روبی به چیزی وابسته نیست. کپی کنید و در پروژه خودتان اجرا کنید.
#
#   PAYAM_RESAN_API_KEY=... ruby examples/v4/campaign-draft.rb
#

# docs:start
require "json"
require "net/http"
require "uri"

payload = {
  "apiKey" => ENV.fetch("PAYAM_RESAN_API_KEY"),
  "title" => "کمپین نمونه",
  "note" => "نمونه اتصال Ruby",
  "sender" => ENV.fetch("PAYAM_RESAN_SENDER").to_i,
  "text" => "سفارش شما ثبت شد.",
  "sendTime" => nil,
  "recipients" => [9121112222],
  "phoneBookGroupIds" => []
}

# sendTime به وقت محلی تهران است؛ nil یعنی فوری.
uri = URI("https://www.payam-resan.com/uapi/v4/campaign/draft")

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

puts "کمپین: #{response['result']['campaignId']}"
puts "گیرندگان: #{response['result']['totalRecipients']}، حذف‌شده: #{response['result']['excludedCount']}"
puts "اعتبار لازم: #{response['result']['requiredCredit']}، اعتبار فعلی: #{response['result']['currentCredit']} ریال"
puts "اعتبار کافی: #{response['result']['canAfford'] ? 'بله' : 'خیر'}"
puts "آماده ثبت: #{response['result']['readyToSubmit'] ? 'بله' : 'خیر'}"
response["result"]["issues"].each do |issue|
  puts "نیاز به بررسی: #{issue}"
end
# docs:end
