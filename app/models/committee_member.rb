class CommitteeMember < ApplicationRecord
  belongs_to :defense
  belongs_to :user

  enum :role, { advisor: "advisor", examiner: "examiner" }

  validates :defense_id, uniqueness: { scope: :user_id }
  validates :role, presence: true
  validate :user_has_availability_for_defense_time
  validate :user_not_in_another_defense_at_same_time

  private

  def user_has_availability_for_defense_time
    return if defense.blank? || user.blank?
    return if defense.scheduled_at.blank? || defense.duration_minutes.blank?

    defense_start = defense.scheduled_at
    defense_end = defense_start + defense.duration_minutes.minutes

    # Verifica se existe alguma availability que cubra completamente o horário da defense
    has_availability = user.availabilities.any? do |availability|
      availability.start_time <= defense_start && availability.end_time >= defense_end
    end

    unless has_availability
      formatted_time = defense_start.strftime("%d/%m/%Y às %H:%M")
      errors.add(:base, "#{user.name} não possui disponibilidade para o horário da banca avaliativa (#{formatted_time})")
    end
  end

  def user_not_in_another_defense_at_same_time
    return if defense.blank? || user.blank?
    return if defense.scheduled_at.blank? || defense.duration_minutes.blank?

    defense_start = defense.scheduled_at
    defense_end = defense_start + defense.duration_minutes.minutes

    # Busca outras defenses do mesmo usuário que conflitem com o horário
    # Um conflito ocorre quando há sobreposição de horários
    # Verifica se outra defense começa antes do fim desta E termina depois do início desta
    # Usa uma abordagem compatível com SQLite e PostgreSQL
    conflicting_defenses = Defense.joins(:committee_members)
                                   .where(committee_members: { user_id: user.id })
                                   .where.not(id: defense.id)
                                   .where("scheduled_at < ?", defense_end)

    # Filtra em Ruby para calcular o fim de cada defense corretamente
    # Isso garante compatibilidade com SQLite e PostgreSQL
    conflicting_defenses = conflicting_defenses.select do |d|
      next false if d.scheduled_at.blank? || d.duration_minutes.blank?
      d_end = d.scheduled_at + d.duration_minutes.minutes
      d.scheduled_at < defense_end && d_end > defense_start
    end

    if conflicting_defenses.any?
      conflicting_defense = conflicting_defenses.first
      conflicting_time = conflicting_defense.scheduled_at.strftime("%d/%m/%Y às %H:%M")
      errors.add(:base, "#{user.name} já está participando de outra banca avaliativa no mesmo horário (#{conflicting_time})")
    end
  end
end
