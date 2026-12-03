#!/usr/bin/env ruby
# frozen_string_literal: true

# SendTokenSingleConcatParam - پارامترهای قالب در یک رشته.
#
# مقدارها با ; و به ترتیب شماره جای‌گاه در p قرار می‌گیرند.
# نام ورودی در POST برابر p و در GET برابر P است؛ شناسه پی‌گیری ورودی ندارد.
#
# جز کتابخانه استاندارد روبی به چیزی وابسته نیست. کپی کنید و در پروژه خودتان اجرا کنید.
#
#   PAYAM_RESAN_API_KEY=... ruby examples/v4/send-token-single-concat-param.rb
#

# docs:start
require "json"
require "net/http"
require "uri"

payload = {
  "apiKey" => ENV.fetch("PAYAM_RESAN_API_KEY"),
  "templateKey" => ENV.fetch("PAYAM_RESAN_TEMPLATE_KEY", "postcode"),
  "destination" => 9121112222,
  "p" => "BARCODE-AAA;شیراز"
}

uri = URI("https://www.payam-resan.com/uapi/v4/SendTokenSingleConcatParam")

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
