# One JSON line per log entry on stdout, so VictoriaLogs can read the fields with `unpack_json`.
# This replaces the RAILS_LOG_TO_STDOUT logger from production.rb (the Dockerfile unsets it).
config.logger = JsonTaggedLogger::Logger.new(ActiveSupport::Logger.new($stdout))

# production.rb sets plain-text log tags after this file runs, so override them later.
# The JSON tags put `request_id` as its own field on every line of a request.
config.before_initialize do |app|
  app.config.log_tags = JsonTaggedLogger::LogTagsConfig.generate(:request_id)
end

# One entry per request instead of the "Started / Processing / Completed" lines.
config.lograge.enabled = true
config.lograge.formatter = Lograge::Formatters::Json.new
