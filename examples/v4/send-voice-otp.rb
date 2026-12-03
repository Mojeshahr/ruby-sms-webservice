#!/usr/bin/env ruby
# frozen_string_literal: true

# SendVoiceOtp - خواندن کد با تماس صوتی.
#
# شماره ثابت هم پذیرفته می‌شود. repeat برابر true کد را دوباره می‌خواند
# و هزینه تماس بیشتر می‌شود؛ parts در پاسخ تعداد پالس قابل پرداخت است.
#
# جز کتابخانه استاندارد روبی به چیزی وابسته نیست. کپی کنید و در پروژه خودتان اجرا کنید.
#
#   PAYAM_RESAN_API_KEY=... ruby examples/v4/send-voice-otp.rb
#

# docs:start
require "json"
require "net/http"
require "uri"

payload = {
  "apiKey" => ENV.fetch("PAYAM_RESAN_API_KEY"),
  "destination" => 9121112222,
  "code" => "123456",
  "userTraceId" => "1001",
  "repeat" => false
}

uri = URI("https://www.payam-resan.com/uapi/v4/SendVoiceOtp")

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

unless response["result"].is_a?(Array)
  abort("ساختار پاسخ وب‌سرویس معتبر نیست.")
end

# شناسه‌های پیام و پی‌گیری رشته‌اند؛ آن‌ها را به عدد تبدیل نکنید.
response["result"].each do |message|
  puts "#{message['userTraceId']} => شناسه #{message['id']}"
  puts "پارت: #{message['parts']}، هزینه: #{message['credit']} ریال"
  puts "خط: #{message['sender']}، متن نهایی: #{message['finalText']}"
end
# docs:end
