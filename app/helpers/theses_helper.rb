module ThesesHelper
  def format_thesis_status(status)
    case status
    when 'approved'
      'Aprovada'
    when 'rejected'
      'Rejeitada'
    when 'ready_for_defense'
      'Pronta para Defesa'
    when 'in_progress'
      'Em Andamento'
    else
      status&.humanize&.titleize || 'Não informado'
    end
  end

  def format_thesis_type(type)
    case type
    when 'tg1'
      'TG1'
    when 'tg2'
      'TG2'
    else
      type&.upcase || 'Não informado'
    end
  end
end
