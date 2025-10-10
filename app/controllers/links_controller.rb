class LinksController < ApplicationController
  before_action :authenticate_user!, except: [:redirect]
  before_action :set_link, only: %i[ show edit update destroy ]

  def index
    @links = current_user.links
  end

  def new
    @link = current_user.links.build 
  end

  def edit
  end

  def create
    @link = current_user.links.build(link_params) 
    if @link.save
      redirect_to @link, notice: "URL encurtada criada com sucesso!"
    else
      render :new, status: :unprocessable_entity
    end
  end

  def update
    respond_to do |format|
      if @link.update(link_params)
        format.html { redirect_to @link, notice: "URL atualizada com sucesso!", status: :see_other }
        format.json { render :show, status: :ok, location: @link }
      else
        format.html { render :edit, status: :unprocessable_entity }
        format.json { render json: @link.errors, status: :unprocessable_entity }
      end
    end
  end

  def show
    @link = current_user.links.find(params[:id]) 
  end

  def redirect
    link = Link.find_by(short_code: params[:short_code])
    if link
      redirect_to link.url, allow_other_host: true
    else
      render plain: "URL não encontrada", status: :not_found
    end
  end

  def destroy
    @link.destroy!

    respond_to do |format|
      format.html { redirect_to links_path, notice: "URL deletada com sucesso!", status: :see_other }
      format.json { head :no_content }
    end
  end

  private
    
  def set_link
    @link = Link.find(params.expect(:id))
  end

  def link_params
    params.require(:link).permit(:url)
  end
end
