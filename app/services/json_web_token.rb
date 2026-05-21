class JsonWebToken
  SECRET_KEY = ENV["JWT_SECRET"].presence || Rails.application.credentials.dig(:jwt_secret).presence || Rails.application.secret_key_base.presence

  def self.encode(payload, exp = 24.hours.from_now)
    payload = payload.dup
    payload[:exp] = exp.to_i
    JWT.encode(payload, secret_key)
  end

  def self.decode(token)
    body = JWT.decode(token, secret_key, true, algorithm: "HS256")[0]
    HashWithIndifferentAccess.new(body)
  rescue JWT::ExpiredSignature, JWT::VerificationError, JWT::DecodeError => e
    raise StandardError, e.message
  end

  def self.secret_key
    SECRET_KEY || raise(
      StandardError,
      "Missing JWT secret. Set JWT_SECRET in the environment or add jwt_secret to Rails credentials."
    )
  end
end