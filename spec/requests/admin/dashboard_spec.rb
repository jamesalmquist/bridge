# spec/requests/admin/dashboard_spec.rb
require 'rails_helper'

RSpec.describe 'Admin::Dashboards', type: :request do
  describe 'GET /index' do
    it 'responds and lands successfully (follows redirect)' do
      account = Account.create!(name: 'Test Account', subdomain: 'test')
      user = User.create!(
        email: 'test@example.com',
        password: 'Password1!',
        password_confirmation: 'Password1!',
        account: account
      )

      sign_in user
      host! "#{account.subdomain}.example.com"

      # If you use ActsAsTenant, keep the tenant context:
      if defined?(ActsAsTenant)
        ActsAsTenant.with_tenant(account) do
          get admin_dashboard_index_path
        end
      else
        get admin_dashboard_index_path
      end

      # Debug helper if needed:
      # puts "STATUS=#{response.status} LOCATION=#{response.location.inspect}"

      # Expect redirect to root, then follow to confirm 200 OK
      expect(response).to have_http_status(:found)
      expect(response).to redirect_to(root_path)

      follow_redirect!
      expect(response).to have_http_status(:success)
      # Optionally assert something on the root page:
      # expect(response.body).to include("Home")
    end
  end
end
