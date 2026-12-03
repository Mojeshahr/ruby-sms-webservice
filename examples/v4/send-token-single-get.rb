#!/usr/bin/env ruby
# frozen_string_literal: true

# SendTokenSingle - ارسال قالب با GET.
#
# در query نام پارامترها P1 تا P10 است، نه p1 تا p10.
# در محیط عملیاتی POST را ترجیح بدهید تا کلید و کد در نشانی ثبت نشوند.
#
# جز کتابخانه استاندارد روبی به چیزی وابسته نیست. کپی کنید و در پروژه خودتان اجرا کنید.
#
#   PAYAM_RESAN_API_KEY=... ruby examples/v4/send-token-single-get.rb
#

# docs:start
require "json"
require "net/http"
require "uri"

query = {
  "ApiKey" => ENV.fetch("PAYAM_RESAN_API_KEY"),
  "TemplateKey" => ENV.fetch("PAYAM_RESAN_TEMPLATE_KEY", "verifycode"),
  "Destination" => 9121112222,
  "P1" => "123456"
}

uri = URI("https://www.payam-resan.com/uapi/v4/SendTokenSingle")
uri.query = URI.encode_www_form(query)

answer = Net::HTTP.start(uri.host, uri.port, use_ssl: true, open_timeout: 30, read_timeout: 30) do |http|
  http.get(uri.request_uri, "source-app" => "fsc-ruby")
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
