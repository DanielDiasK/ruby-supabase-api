require 'sinatra'
require 'httparty'
require 'dotenv/load'

# Configuração do Supabase
SUPABASE_URL = ENV['SUPABASE_URL']
SUPABASE_KEY = ENV['SUPABASE_KEY']

# Endpoint para buscar produtos
get '/products' do
  response = HTTParty.get(
    "#{SUPABASE_URL}/rest/v1/products",
    headers: {
      "apikey" => SUPABASE_KEY,
      "Authorization" => "Bearer #{SUPABASE_KEY}",
      "Content-Type" => "application/json",
      "Accept" => "application/json",
      "Accept-Encoding" => "identity"
    }
  )
  status response.code
  response.body
end

# Endpoint para clientes acessarem produtos
get '/clientes/products' do
  response = HTTParty.get(
    "#{SUPABASE_URL}/rest/v1/products",
    headers: {
      "apikey" => SUPABASE_KEY,
      "Authorization" => "Bearer #{SUPABASE_KEY}",
      "Content-Type" => "application/json",
      "Accept" => "application/json",
      "Accept-Encoding" => "identity"
    }
  )
  status response.code
  response.body
end
