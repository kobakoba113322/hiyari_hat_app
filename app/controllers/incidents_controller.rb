class IncidentsController < ApplicationController
  def index
    @incidents = Incident.includes(:user).order(created_at: :desc)  end

  def new
    @incident = Incident.new
  end

  def create
    @incident = current_user.incidents.new(incident_params)
    if @incident.save
      redirect_to incidents_path, notice: "作成しました"
    else
      flash.now[:alert] = "作成できませんでした"
      render :new
    end
  end

  def show
    @incident = Incident.find(params[:id])
  end

  def edit
    @incident = Incident.find(params[:id])

  end

  def update
    @incident = Incident.find(params[:id])
    if @incident.update(incident_params)
      redirect_to incidents_path, notice: "更新しました"
    else
      flash.now[:alert] = "更新できませんでした"
      render :edit
    end
  end

  def destroy
    @incident = Incident.find(params[:id])
    @incident.destroy
    redirect_to incidents_path, notice: "削除しました"
  end

  private

  def incident_params
    params.require(:incident).permit(:date, :title, :place, :content)
  end
end
