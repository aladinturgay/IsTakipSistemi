class Project < ApplicationRecord
  belongs_to :user
  has_many :tasks, dependent: :destroy

  # Bu metot projenin tamamlanma yüzdesini hesaplar
  def completion_percentage
    return 0 if tasks.empty?
    
    completed_tasks = tasks.where(completed: true).count
    total_tasks = tasks.count
    
    ((completed_tasks.to_f / total_tasks) * 100).round
  end

  # Bu metot projenin bitmesine kaç gün kaldığını hesaplar
  def remaining_days
    return "Tarih Belirtilmedi" unless deadline
    
    days = (deadline.to_date - Date.today).to_i
    
    if days > 0
      "#{days} gün kaldı"
    elsif days == 0
      "Bugün son gün!"
    else
      "Süresi geçti (#{days.abs} gün)"
    end
  end
end