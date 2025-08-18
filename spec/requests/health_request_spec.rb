require 'rails_helper'

RSpec.describe Rails::HealthController, type: :request do
  describe "GET /up" do
    subject { get '/up' }

    it "renders a successful response" do
      subject
      is_expected.to eq(200)
    end
  end
end
