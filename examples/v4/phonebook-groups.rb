#!/usr/bin/env ruby
# frozen_string_literal: true

# phonebook/groups - گروه‌های دفترچه تلفن.
#
# شناسه هر گروه برای افزودن و حذف مخاطب یا ارسال کمپین به کار می‌رود.
# کلید باید مجوز Phonebook داشته باشد.
#
# جز کتابخانه استاندارد روبی به چیزی وابسته نیست. کپی کنید و در پروژه خودتان اجرا کنید.
#
#   PAYAM_RESAN_API_KEY=... ruby examples/v4/phonebook-groups.rb
#

# docs:start
require "json"
require "net/http"
require "uri"

payload = {
  "apiKey" => ENV.fetch("PAYAM_RESAN_API_KEY")
}

uri = URI("https://www.payam-resan.com/uapi/v4/phonebook/groups")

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

response["result"].each do |group|
  puts "#{group['id']}: #{group['name']}، تعداد: #{group['contactCount'] || 'نامشخص'}"
end
# docs:end
