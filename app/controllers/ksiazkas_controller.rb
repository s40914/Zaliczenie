class KsiazkasController < ApplicationController
  before_action :set_ksiazka, only: %i[ show edit update destroy ]

  # GET /ksiazkas or /ksiazkas.json
  def index
    @ksiazkas = Ksiazka.all
  end

  # GET /ksiazkas/1 or /ksiazkas/1.json
  def show
  end

  # GET /ksiazkas/new
  def new
    @ksiazka = Ksiazka.new
  end

  # GET /ksiazkas/1/edit
  def edit
  end

  # POST /ksiazkas or /ksiazkas.json
  def create
    @ksiazka = Ksiazka.new(ksiazka_params)

    respond_to do |format|
      if @ksiazka.save
        format.html { redirect_to @ksiazka, notice: "Ksiazka was successfully created." }
        format.json { render :show, status: :created, location: @ksiazka }
      else
        format.html { render :new, status: :unprocessable_entity }
        format.json { render json: @ksiazka.errors, status: :unprocessable_entity }
      end
    end
  end

  # PATCH/PUT /ksiazkas/1 or /ksiazkas/1.json
  def update
    respond_to do |format|
      if @ksiazka.update(ksiazka_params)
        format.html { redirect_to @ksiazka, notice: "Ksiazka was successfully updated.", status: :see_other }
        format.json { render :show, status: :ok, location: @ksiazka }
      else
        format.html { render :edit, status: :unprocessable_entity }
        format.json { render json: @ksiazka.errors, status: :unprocessable_entity }
      end
    end
  end

  # DELETE /ksiazkas/1 or /ksiazkas/1.json
  def destroy
    @ksiazka.destroy!

    respond_to do |format|
      format.html { redirect_to ksiazkas_path, notice: "Ksiazka was successfully destroyed.", status: :see_other }
      format.json { head :no_content }
    end
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_ksiazka
      @ksiazka = Ksiazka.find(params.expect(:id))
    end

    # Only allow a list of trusted parameters through.
    def ksiazka_params
      params.expect(ksiazka: [ :tytul, :rok ])
    end
end
