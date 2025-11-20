module DefensesHelper
  def format_defense_status(status)
    case status
    when 'completed'
      'Concluída'
    when 'cancelled'
      'Cancelada'
    when 'scheduled'
      'Agendada'
    else
      status&.humanize&.titleize || 'Não informado'
    end
  end
end
