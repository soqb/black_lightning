class Admin::DebtsController < AdminController
  def index
    authorize! :index, Admin::Debt
    @title = "All Debts"

    @editable_block_name = "Index - /Admin/Debt Description"

    @q     = User.ransack(params[:q], auth_object: current_ability)
    @q.sorts = [ "name asc" ] unless @q.sorts.present?
    @users = @q.result(distinct: true).in_group(:member)

    @users = @users.in_debt if params[:show_in_debt_only] == "1"

    @users = @users.page(params[:page]).per(15)

    respond_to do |format|
      format.html
      format.turbo_stream { render_index_stream_or_full(fragment: "shared/pages/index") }
    end
  end

  def show
    debt = Admin::Debt.new(params[:id].to_i)

    authorize! :show, debt

    @user = User.find(params[:id])

    prefix = @user == current_user ? "You are " : "#{@user.name} is "

    @message = prefix + @user.debt_message_suffix

    @title = "Debt status for #{@user.nice_name}"

    respond_to do |format|
      format.html
    end
  end
end
