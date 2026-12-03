#!/usr/bin/env ruby
# frozen_string_literal: true

# StatusByUserTraceId - گزارش تحویل با شناسه خودتان.
#
# پس از timeout، پیش از ارسال دوباره، ثبت شدن پیام را اینجا بررسی کنید.
# کد ۸ یعنی شناسه یافت نشد؛ ۰، ۱، ۲، ۳ و ۱۰ را بعداً دوباره استعلام کنید.
#
# جز کتابخانه استاندارد روبی به چیزی وابسته نیست. کپی کنید و در پروژه خودتان اجرا کنید.
#
#   PAYAM_RESAN_API_KEY=... ruby examples/v4/status-by-user-trace-id.rb
#

# docs:start
require "json"
require "net/http"
require "uri"

payload = {
  "apiKey" => ENV.fetch("PAYAM_RESAN_API_KEY"),
  "userTraceIds" => ["1001", "1002"]
}

uri = URI("https://www.payam-resan.com/uapi/v4/StatusByUserTraceId")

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

pending = [0, 1, 2, 3, 10]

response["result"].each do |message|
  if message["statusCode"] == 8
    puts "#{message['userTraceId']}: ثبت نشده"
    next
  end

  again = pending.include?(message["statusCode"]) ? " (بعداً دوباره بپرسید)" : ""
  puts "#{message['userTraceId']}: #{message['status']}#{again}"
  unless message["rejectionReason"].nil?
    puts "دلیل رد: #{message['rejectionReason']}"
  end
end
# docs:end
