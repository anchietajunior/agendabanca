class PagesController < ApplicationController
  def dashboard
    if authenticated?
      # Bancas avaliativas em que o usuário está presente, ordenadas por proximidade de data
      @upcoming_defenses = Defense.joins(:committee_members)
                                  .where(committee_members: { user_id: Current.user.id })
                                  .where("scheduled_at >= ?", Time.current)
                                  .order(scheduled_at: :asc)
                                  .includes(:thesis, :users, committee_members: :user)
                                  .limit(10)

      # Teses em que o usuário é orientador
      @theses_as_advisor = Thesis.where(advisor: Current.user)
                                 .order(created_at: :desc)
                                 .includes(:students, :advisor)
                                 .limit(10)
    end
  end

  def agenda
    if authenticated?
      # Bancas avaliativas em que o usuário está presente como membro da comissão
      member_ids = Defense.joins(:committee_members)
                          .where(committee_members: { user_id: Current.user.id })
                          .pluck(:id)
      
      # Bancas avaliativas em que o usuário está presente como orientador da tese
      advisor_ids = Defense.joins(thesis: :advisor)
                           .where(theses: { advisor_id: Current.user.id })
                           .pluck(:id)
      
      # Combina ambas as listas de IDs e remove duplicatas
      all_ids = (member_ids + advisor_ids).uniq
      
      @defenses = Defense.where(id: all_ids)
                        .includes(thesis: :advisor, users: [], committee_members: :user)
                        .order(scheduled_at: :asc)
    end
  end
end
