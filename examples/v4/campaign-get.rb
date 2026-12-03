#!/usr/bin/env ruby
# frozen_string_literal: true

# campaign/get - پیشرفت و هزینه خالص کمپین.
#
# reducedCredit مبلغ کسرشده منهای مبلغ برگشتی و به ریال است.
# فهرست گیرندگان فقط پس از recipientsSeeded برابر true آماده دریافت است.
#
# جز کتابخانه استاندارد روبی به چیزی وابسته نیست. کپی کنید و در پروژه خودتان اجرا کنید.
#
#   PAYAM_RESAN_API_KEY=... ruby examples/v4/campaign-get.rb
#

# docs:start
require "json"
require "net/http"
require "uri"

payload = {
  "apiKey" => ENV.fetch("PAYAM_RESAN_API_KEY"),
  "campaignId" => ENV.fetch("PAYAM_RESAN_CAMPAIGN_ID")
}

uri = URI("https://www.payam-resan.com/uapi/v4/campaign/get")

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

puts "کمپین: #{response['result']['campaignId']}، #{response['result']['title']}"
puts "وضعیت: #{response['result']['status']} — #{response['result']['statusTitle']}"
puts "پیشرفت: #{response['result']['processed']} از #{response['result']['total']} (#{response['result']['percent']}٪)"
puts "هزینه خالص: #{response['result']['reducedCredit']} ریال"
puts "گیرندگان آماده‌اند: #{response['result']['recipientsSeeded'] ? 'بله' : 'خیر'}"
response["result"]["statusCounts"].each do |count|
  # این status از جدول گیرندگان کمپین است، نه جدول StatusById.
  puts "#{count['status']}: #{count['title']} — #{count['count']}"
end
# docs:end
