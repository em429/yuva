class Habit < ApplicationRecord
  has_many :habit_completions

  def current_streak
    streak = 0
    (3.days.ago.to_date..Date.today).each do |date|
       break unless habit_completions.where(date: date).exists?
       streak += 1
    end
    streak
   end

end
