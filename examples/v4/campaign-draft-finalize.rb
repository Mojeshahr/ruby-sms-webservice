#!/usr/bin/env ruby
# frozen_string_literal: true

# campaign/draft/finalize - نهایی‌سازی پیش‌نویس.
#
# این متد ارسال را نهایی می‌کند؛ برخلاف submit، خطا پیش‌نویس را حذف نمی‌کند.
# campaignId را از پاسخ ساخت پیش‌نویس بگیرید و ابتدا هزینه و issues را بررسی کنید.
#
# جز کتابخانه استاندارد روبی به چیزی وابسته نیست. کپی کنید و در پروژه خودتان اجرا کنید.
#
#   PAYAM_RESAN_API_KEY=... ruby examples/v4/campaign-draft-finalize.rb
#

# docs:start
require "json"
require "net/http"
require "uri"

payload = {
  "apiKey" => ENV.fetch("PAYAM_RESAN_API_KEY"),
  "campaignId" => ENV.fetch("PAYAM_RESAN_CAMPAIGN_ID")
}

uri = URI("https://www.payam-resan.com/uapi/v4/campaign/draft/finalize")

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
puts "وضعیت: #{response['result']['status']} — #{response['result']['statusTitle']}"
# null لزوماً زمان ارسال را مشخص نمی‌کند؛ وضعیت را هم بررسی کنید.
puts "زمان ارسال: #{response['result']['scheduledAt'] || 'در پاسخ مشخص نشده'}"
# docs:end
