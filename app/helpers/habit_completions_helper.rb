module HabitCompletionsHelper

  def completion_class(habit, date)
    if habit.habit_completions.where(date: date).exists?
      'habit-completed'
    elsif date == Date.today
      'habit-today'
    else
      'habit-default'
    end
  end

end
