class SessionsController < ApplicationController
  skip_before_action :require_login, only: [:new, :create]
  def new
  end

  def create
    # ① 空欄チェック
    if params[:name].blank? || params[:password].blank?
      flash.now[:alert] = "名前とパスワードを入力してください"
      return render :new
    end

    # ② 登録ユーザー確認
    user = User.find_by(name: params[:name])

    if user && user.authenticate(params[:password])
      session[:user_id] = user.id
      redirect_to incidents_path, notice: "ログイン成功"
    else
      flash.now[:alert] = "ログインできません"
      render :new
    end
  end

  def destroy
  end
end
