# frozen_string_literal: true

require "open3"
require "bundler"

RSpec.describe Bundler do
  it "lets each platform resolve current dependencies without a tracked lockfile" do
    repo = File.expand_path("..", __dir__)
    tracked, tracked_status = Open3.capture2("git", "ls-files", "--cached",
                                             "--", "Gemfile.lock", chdir: repo)
    deleted, deleted_status = Open3.capture2("git", "ls-files", "--deleted",
                                             "--", "Gemfile.lock", chdir: repo)

    expect(tracked_status).to be_success
    expect(deleted_status).to be_success
    expect(tracked.lines - deleted.lines).to be_empty
  end
end
