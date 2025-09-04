require 'rspec/core/rake_task'

# Default task runs student specs only
RSpec::Core::RakeTask.new(:spec) do |task|
  task.pattern = 'spec/student/**/*_spec.rb'
  task.rspec_opts = ['--color', '--format', 'documentation']
end

# Task to run meta specs (checker specs)
RSpec::Core::RakeTask.new(:meta) do |task|
  task.pattern = 'spec/meta/**/*_spec.rb'
  task.rspec_opts = ['--color', '--format', 'documentation']
end

# Task to run all specs
RSpec::Core::RakeTask.new(:all) do |task|
  task.pattern = 'spec/**/*_spec.rb'
  task.rspec_opts = ['--color', '--format', 'documentation']
end

desc 'Run student specs only (default)'
task default: :spec

desc 'Check if student implementation meets requirements'
task check: :meta

desc 'Run a quick count of implemented specs'
task :count do
  student_dir = File.join(File.dirname(__FILE__), 'spec', 'student')
  total_specs = 0

  Dir.glob(File.join(student_dir, '**', '*_spec.rb')).each do |file|
    content = File.read(file)
    file_specs = content.scan(/^\s*#\s*\d+\./).length
    puts "#{File.basename(file)}: #{file_specs} specs"
    total_specs += file_specs
  end

  puts "\nTotal specs: #{total_specs}/500"
  puts "Progress: #{(total_specs / 500.0 * 100).round(1)}%"
end
