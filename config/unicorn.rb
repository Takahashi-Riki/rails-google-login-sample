worker_processes Integer(ENV.fetch("WEB_CONCURRENCY", 2))
working_directory File.expand_path("..", __dir__)
preload_app true

before_fork do |_server, _worker|
  Signal.trap('TERM') { Process.kill('QUIT', Process.pid) }
end

pid File.expand_path('../tmp/pids/unicorn.pid', __dir__)

stderr_path File.expand_path('../log/unicorn.stderr.log', __dir__)
stdout_path File.expand_path('../log/unicorn.stdout.log', __dir__)

timeout Integer(ENV.fetch('UNICORN_TIMEOUT', 30))
