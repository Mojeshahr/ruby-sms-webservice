#!/usr/bin/env ruby
# frozen_string_literal: true

# phonebook/group-with-contacts - ساخت گروه همراه مخاطبان.
#
# شماره نامعتبر کل درخواست را رد می‌کند و شماره تکراری یک بار ذخیره می‌شود.
# تعداد ردیف‌ها، تعداد درج‌شده و خطاهای ردیف‌ها را هم بررسی کنید.
#
# جز کتابخانه استاندارد روبی به چیزی وابسته نیست. کپی کنید و در پروژه خودتان اجرا کنید.
#
#   PAYAM_RESAN_API_KEY=... ruby examples/v4/phonebook-group-with-contacts.rb
#

# docs:start
require "json"
require "net/http"
require "uri"

payload = {
  "apiKey" => ENV.fetch("PAYAM_RESAN_API_KEY"),
  "name" => "مشتریان نمونه",
  "contacts" => [
    {
      "mobile" => 9121112222,
      "firstName" => "علی",
      "lastName" => "احمدی"
    }
  ]
}

uri = URI("https://www.payam-resan.com/uapi/v4/phonebook/group-with-contacts")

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

puts "شناسه گروه: #{response['result']['groupId']}"
puts "ردیف‌ها: #{response['result']['totalRows']}، درج‌شده: #{response['result']['inserted']}"
response["result"]["errors"].each do |row|
  puts "ردیف #{row['index']}: #{row['title']} — #{row['problems'].join('، ')}"
end
exit(1) unless response["result"]["errors"].empty?
# docs:end
