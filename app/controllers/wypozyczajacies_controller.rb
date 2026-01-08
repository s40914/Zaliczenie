class WypozyczajaciesController < ApplicationController
  before_action :set_wypozyczajacy, only: %i[ show edit update destroy ]

  # GET /wypozyczajacies or /wypozyczajacies.json
  def index
    @wypozyczajacies = Wypozyczajacy.all
  end

  # GET /wypozyczajacies/1 or /wypozyczajacies/1.json
  def show
  end

  # GET /wypozyczajacies/new
  def new
    @wypozyczajacy = Wypozyczajacy.new
  end

  # GET /wypozyczajacies/1/edit
  def edit
  end

  # POST /wypozyczajacies or /wypozyczajacies.json
  def create
    @wypozyczajacy = Wypozyczajacy.new(wypozyczajacy_params)

    respond_to do |format|
      if @wypozyczajacy.save
        format.html { redirect_to @wypozyczajacy, notice: "Wypozyczajacy was successfully created." }
        format.json { render :show, status: :created, location: @wypozyczajacy }
      else
        format.html { render :new, status: :unprocessable_entity }
        format.json { render json: @wypozyczajacy.errors, status: :unprocessable_entity }
      end
    end
  end

  # PATCH/PUT /wypozyczajacies/1 or /wypozyczajacies/1.json
  def update
    respond_to do |format|
      if @wypozyczajacy.update(wypozyczajacy_params)
        format.html { redirect_to @wypozyczajacy, notice: "Wypozyczajacy was successfully updated.", status: :see_other }
        format.json { render :show, status: :ok, location: @wypozyczajacy }
      else
        format.html { render :edit, status: :unprocessable_entity }
        format.json { render json: @wypozyczajacy.errors, status: :unprocessable_entity }
      end
    end
  end

  # DELETE /wypozyczajacies/1 or /wypozyczajacies/1.json
  def destroy
    @wypozyczajacy.destroy!

    respond_to do |format|
      format.html { redirect_to wypozyczajacies_path, notice: "Wypozyczajacy was successfully destroyed.", status: :see_other }
      format.json { head :no_content }
    end
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_wypozyczajacy
      @wypozyczajacy = Wypozyczajacy.find(params.expect(:id))
    end

    # Only allow a list of trusted parameters through.
    def wypozyczajacy_params
      params.expect(wypozyczajacy: [ :imie, :nazwisko ])
    end
end
