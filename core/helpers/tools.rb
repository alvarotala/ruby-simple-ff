module Helpers
  module Tools
    # Utility functions for loading and processing YAML prompt templates.
    #
    # Expected YAML structure (stored under docs/<name>.yml):
    #
    # role: "<assistant role>"
    # prompt: |-
    #   <multi-line prompt that may include {{placeholders}}>
    #
    # Both keys are required.
    
    require 'yaml'

    # Provides a simple global `log` method that appends messages to a log file.
    # The log file (and its parent directory) will be created automatically if they
    # don't exist.
    #
    # Usage:
    #   log "Usuario creado: #{user.id}"
    #   log "Algo ocurrió", "/ruta/personalizada/mi_app.log"
    #
    # Params:
    # - message: String – texto a escribir en el log.
    # - log_path: String – ruta completa del archivo log (opcional). Si no se
    #             especifica, se usará `log/application.log` en la raíz del
    #             proyecto.

    def log(message, color: nil)
      # Skip logging in production mode
      return if ENV['RACK_ENV'] == 'production'
      
      raise ArgumentError, 'message cannot be nil' if message.nil?

      # Abrir en modo append y escribir la línea con timestamp
      File.open(DEFAULT_LOG_PATH, 'a') do |file|
        timestamp = Time.now.strftime('%Y-%m-%d %H:%M:%S')
        formatted = "[#{timestamp}] #{message}"
        file.puts formatted

        # Colorize only the STDOUT output (not the file) if a valid color is provided
        if color && formatted.respond_to?(:colorize)
          $stdout.puts formatted.colorize(color)
        else
          $stdout.puts formatted
        end
      end
    rescue StandardError => e
      warn "[LoggingHelper] Error al escribir en el log: #{e.message}"
    end

    # Load a YAML template by name and interpolate the provided variables.
    #
    # Params:
    # - template_name: String. The filename (without extension) inside the docs/ directory.
    # - vars: Hash<String, Object>. Variables to replace in the loaded role and prompt strings.
    #         Placeholders use the {{key}} syntax.
    #
    # Returns: Hash with symbol keys :role and :prompt containing the interpolated strings.
    # Raises: ArgumentError if the template file cannot be found.
    def template(template_name, vars = {})
      raise ArgumentError, 'template_name cannot be nil or empty' if template_name.nil? || template_name.strip.empty?

      # Build absolute path to the YAML template (relative to project root).
      file_path = File.expand_path("../../docs/#{template_name}.yml", __dir__)
      raise ArgumentError, "Template file not found: #{file_path}" unless File.exist?(file_path)

      data = YAML.load_file(file_path) || {}
      role   = data['role']   || ''
      prompt = data['prompt'] || ''

      {
        role:   substitute_vars(role, vars),
        prompt: substitute_vars(prompt, vars)
      }
    end

    def json_request_params
      JSON.parse(request.body.read) rescue {}
    end

    def json_strip(string)
      JSON.parse(string.gsub(/```json\n/, '').gsub(/\n```/, ''))
    end

    # Clean payload object from nil values (recursively for nested hashes/arrays)
    def deep_compact(obj)
      case obj
      when Hash
        obj.each_with_object({}) do |(k, v), h|
          compacted = deep_compact(v)
          h[k] = compacted unless compacted.nil? || (compacted.respond_to?(:empty?) && compacted.empty?)
        end
      when Array
        obj.map { |v| deep_compact(v) }.reject { |v| v.nil? || (v.respond_to?(:empty?) && v.empty?) }
      else
        obj
      end
    end

    def clean_slug(slug)
      slug.downcase
        .gsub(/[^a-z0-9\s-]/, '') # Remove special characters except spaces and hyphens
        .gsub(/\s+/, '-')         # Replace spaces with hyphens
        .gsub(/-+/, '-')          # Replace multiple hyphens with single hyphen
        .gsub(/^-|-$/, '')        # Remove leading/trailing hyphens
    end

    def escape_javascript(string)
      string.to_s.gsub("'", "\\'").gsub('"', '\\"').gsub("\n", '\\n')
    end

    def logged_in?
      session[:user_session].present?
    end

    private

    # Replace all occurrences of {{key}} in the given text using the supplied vars.
    def substitute_vars(text, vars)
      return text if vars.nil? || vars.empty? || text.nil?

      vars.reduce(text) do |acc, (key, value)|
        acc.gsub("{{#{key}}}", value.to_s)
      end
    end
  end
end
