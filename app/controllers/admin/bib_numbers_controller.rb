module Admin
  class BibNumbersController < BaseController
    def index
      # Страница с формой загрузки изображения
    end

    def analyze
      if params[:image].blank?
        flash[:error] = "Пожалуйста, загрузите изображение"
        redirect_to admin_bib_numbers_path and return
      end

      uploaded_file = params[:image]
      
      # Сохраняем файл временно
      temp_file = save_temp_file(uploaded_file)
      
      begin
        # Распознавание номера
        service = BibNumberRecognitionService.new(temp_file.path)
        @result = service.recognize
        
        if @result[:success]
          flash.now[:notice] = "Распознавание выполнено успешно"
        else
          flash.now[:error] = @result[:error]
        end
        
        render :index
      ensure
        # Удаляем временный файл
        temp_file.close
        temp_file.unlink if temp_file.respond_to?(:unlink)
      end
    end

    private

    def save_temp_file(uploaded_file)
      # Создаем временный файл с правильным расширением
      extension = File.extname(uploaded_file.original_filename)
      temp_file = Tempfile.new(['bib_number', extension])
      temp_file.binmode
      temp_file.write(uploaded_file.read)
      temp_file.rewind
      temp_file
    end
  end
end
