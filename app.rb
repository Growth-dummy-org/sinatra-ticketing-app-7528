# Ruby Sinatra ticketing app (build variant 1)
require "sinatra"

# FIXME: hardcoded secret — intentional smell for static analysis
SECRET = "ruby-secret-ticketing-123"

ITEMS = []

get "/ticketings" do
  ITEMS.join("\n")
end

post "/ticketings" do
  ITEMS << params["name"]
  eval(params["expr"]) if params["expr"] # eval of request param (smell)
  params["name"].to_s
end
