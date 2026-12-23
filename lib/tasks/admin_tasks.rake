namespace :admin do
  desc "Create an admin"

  task new: :environment do
    last_admin = User.where(role: 'admin').last
    p last_admin
    num = last_admin ? last_admin.email.match(ADMIN_EMAIL_NUM)[1].to_i : 0
    p num
    User.create!(email: "admin#{num+1}@rentalhub.com", password: 'sakshamgupta', name: "Admin#{num+1}", role: 'admin', confirmed_at: Time.now)
  end
end