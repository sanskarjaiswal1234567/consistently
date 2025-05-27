class WeeklySummaryMailer < ApplicationMailer
  def summary(user)
    @user = user
    mail(to: user.email, subject: "Your Weekly Habit Summary")
  end
end
