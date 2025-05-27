class Habit < ApplicationRecord
  belongs_to :user
  has_many :habit_checkins, dependent: :destroy
  validates :name, presence: true

  def checked_in_dates
    habit_checkins.pluck(:date)
  end

  def checked_in?(date)
    habit_checkins.exists?(date: date)
  end

  def mark_checkin(date = Date.today)
    habit_checkins.find_or_create_by(date: date)
  end

  def current_streak
    streak = 0
    day = Date.today
    while checked_in?(day)
      streak += 1
      day -= 1
    end
    streak
  end

  def longest_streak
    dates = checked_in_dates.sort
    return 0 if dates.empty?

    streaks = []
    streak = 1

    dates.each_cons(2) do |a, b|
      if b == a + 1
        streak += 1
      else
        streaks << streak
        streak = 1
      end
    end
    streaks << streak
    streaks.max
  end

  def consistency
    return 0 if Date.today < created_at.to_date
    total_days = (Date.today - created_at.to_date + 1).to_i
    return 0 if total_days == 0
    (checked_in_dates.count.to_f / total_days * 100).round(1)
  end
end
