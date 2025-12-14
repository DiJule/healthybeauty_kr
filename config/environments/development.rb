require "active_support/core_ext/integer/time"

Rails.application.configure do
  # Settings specified here will take precedence over those in config/application.rb.

  # Reload code on every request (development mode)
  config.enable_reloading = true

  # Do not eager load code on boot.
  config.eager_load = false

  # Show full error reports.
  config.consider_all_requests_local = true

  # Enable server timing.
  config.server_timing = true

  # Enable/disable caching.
  if Rails.root.join("tmp/caching-dev.txt").exist?
    config.action_controller.perform_caching = true
    config.action_controller.enable_fragment_cache_logging = true

    config.cache_store = :memory_store
    config.public_file_server.headers = {
      "Cache-Control" => "public, max-age=#{2.days.to_i}"
    }
  else
    config.action_controller.perform_caching = false
    config.cache_store = :null_store
  end

  # Store uploaded files on the local file system
  config.active_storage.service = :local

  # Action Mailer
  config.action_mailer.raise_delivery_errors = false
  config.action_mailer.perform_caching = false
  config.action_mailer.default_url_options = { host: "localhost", port: 3000 }

  # Deprecations
  config.active_support.deprecation = :log
  config.active_support.disallowed_deprecation = :raise
  config.active_support.disallowed_deprecation_warnings = []

  # Active Record
  config.active_record.migration_error = :page_load
  config.active_record.verbose_query_logs = true

  # Active Job
  config.active_job.verbose_enqueue_logs = true

  # Assets
  config.assets.quiet = true

  # --------------------------------------------------
  # FIX for Windows: disable Sprockets cache (EACCES)
  # --------------------------------------------------
  config.assets.cache_store = :null_store

  config.assets.configure do |env|
    env.cache = ActiveSupport::Cache::NullStore.new
  end

  # Views
  config.action_view.annotate_rendered_view_with_filenames = true

  # Controllers
  config.action_controller.raise_on_missing_callback_actions = true

  # RuboCop autocorrect (optional)
  # config.generators.apply_rubocop_autocorrect_after_generate!
end
