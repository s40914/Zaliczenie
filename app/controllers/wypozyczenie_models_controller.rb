class WypozyczenieModelsController < ApplicationController
  before_action :set_wypozyczenie_model, only: %i[ show edit update destroy ]

  # GET /wypozyczenie_models or /wypozyczenie_models.json
  def index
    @wypozyczenie_models = WypozyczenieModel.all
  end

  # GET /wypozyczenie_models/1 or /wypozyczenie_models/1.json
  def show
  end

  # GET /wypozyczenie_models/new
  def new
    @wypozyczenie_model = WypozyczenieModel.new
  end

  # GET /wypozyczenie_models/1/edit
  def edit
  end

  # POST /wypozyczenie_models or /wypozyczenie_models.json
  def create
    @wypozyczenie_model = WypozyczenieModel.new(wypozyczenie_model_params)

    respond_to do |format|
      if @wypozyczenie_model.save
        format.html { redirect_to @wypozyczenie_model, notice: "Wypozyczenie model was successfully created." }
        format.json { render :show, status: :created, location: @wypozyczenie_model }
      else
        format.html { render :new, status: :unprocessable_entity }
        format.json { render json: @wypozyczenie_model.errors, status: :unprocessable_entity }
      end
    end
  end

  # PATCH/PUT /wypozyczenie_models/1 or /wypozyczenie_models/1.json
  def update
    respond_to do |format|
      if @wypozyczenie_model.update(wypozyczenie_model_params)
        format.html { redirect_to @wypozyczenie_model, notice: "Wypozyczenie model was successfully updated.", status: :see_other }
        format.json { render :show, status: :ok, location: @wypozyczenie_model }
      else
        format.html { render :edit, status: :unprocessable_entity }
        format.json { render json: @wypozyczenie_model.errors, status: :unprocessable_entity }
      end
    end
  end

  # DELETE /wypozyczenie_models/1 or /wypozyczenie_models/1.json
  def destroy
    @wypozyczenie_model.destroy!

    respond_to do |format|
      format.html { redirect_to wypozyczenie_models_path, notice: "Wypozyczenie model was successfully destroyed.", status: :see_other }
      format.json { head :no_content }
    end
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_wypozyczenie_model
      @wypozyczenie_model = WypozyczenieModel.find(params.expect(:id))
    end

    # Only allow a list of trusted parameters through.
    def wypozyczenie_model_params
      params.expect(wypozyczenie_model: [ :ksiazka_id, :wypozyczajacy_id, :data_wypozyczenia ])
    end
end
