# frozen_string_literal: true

require 'mina/rails'
require 'mina/git'
require 'mina/rvm'
require 'dotenv'

Dotenv.load('.env')

set :application_name, 'grizzledbear'
set :domain, ENV['DOMAIN']
set :port, '2222'
set :user, 'deployer'
set :deploy_to, '/home/deployer/apps/grizzledbear'
set :repository, ENV['REPOSITORY_URL']
set :branch, 'new-event'

set :shared_dirs, fetch(:shared_dirs, []).push(
  'storage',
  'public/vite'
)

set :shared_files, fetch(:shared_files, []).push(
  'config/database.yml',
  'config/credentials.yml.enc',
  'config/master.key',
  '.env'
)

task :remote_environment do
  invoke :'rvm:use', 'ruby-3.2.2@default'
end

task :setup do
  command %(
    if [ ! -d "$HOME/.nvm" ]; then
      curl -o- https://raw.githubusercontent.com/nvm-sh/nvm/v0.39.7/install.sh | bash
    fi
  )
end

desc 'Deploys the current version to the server.'
task :deploy do
  deploy do
    invoke :'git:clone'
    invoke :'deploy:link_shared_paths'
    invoke :'bundle:install'
    invoke :'rails:db_migrate'
    command %(bundle exec rails db:migrate RAILS_ENV=production)

    # Vite assets are built locally (server's old glibc can't run Node 18+,
    # which Vite requires) and rsynced to shared/public/vite before deploy.
    # Use `bin/deploy` instead of `mina deploy` directly.

    on :launch do
      in_path(fetch(:current_path)) do
        command %(mkdir -p tmp/)
        command %(touch tmp/restart.txt)
      end
    end
  end
end
