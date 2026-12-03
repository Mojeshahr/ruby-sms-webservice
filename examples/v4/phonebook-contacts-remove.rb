#!/usr/bin/env ruby
# frozen_string_literal: true

# phonebook/contacts/remove - حذف مخاطبان یک گروه.
#
# شماره‌های mobiles از گروه مشخص‌شده حذف می‌شوند، نه خود گروه.
# نتیجه removed تعداد مخاطبان حذف‌شده را نشان می‌دهد.
#
# جز کتابخانه استاندارد روبی به چیزی وابسته نیست. کپی کنید و در پروژه خودتان اجرا کنید.
#
#   PAYAM_RESAN_API_KEY=... ruby examples/v4/phonebook-contacts-remove.rb
#

# docs:start
require "json"
require "net/http"
require "uri"

payload = {
  "apiKey" => ENV.fetch("PAYAM_RESAN_API_KEY"),
  "groupId" => ENV.fetch("PAYAM_RESAN_GROUP_ID"),
  "mobiles" => [9121112222]
}

uri = URI("https://www.payam-resan.com/uapi/v4/phonebook/contacts/remove")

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

puts "گروه #{response['result']['groupId']}، حذف‌شده: #{response['result']['removed']}"
# docs:end
