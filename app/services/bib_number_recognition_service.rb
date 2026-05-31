class BibNumberRecognitionService
  def initialize(image_path)
    @image_path = image_path
  end

  def recognize
    return { error: "Файл не найден" } unless File.exist?(@image_path)

    begin
      # Обработка изображения для улучшения распознавания
      processed_image = preprocess_image
      
      # OCR распознавание
      image = RTesseract.new(processed_image, lang: 'eng')
      text = image.to_s.strip
      
      # Извлечение цифр из текста
      numbers = extract_numbers(text)
      
      # Поиск участника по номеру
      participant = find_participant(numbers)
      
      {
        raw_text: text,
        detected_numbers: numbers,
        participant: participant,
        success: true
      }
    rescue => e
      { error: e.message, success: false }
    ensure
      # Удаляем временный обработанный файл если он был создан
      File.delete(processed_image) if processed_image && processed_image != @image_path && File.exist?(processed_image)
    end
  end

  private

  def preprocess_image
    require 'mini_magick'
    
    # Создаем временный файл для обработанного изображения
    temp_path = "#{@image_path}_processed.png"
    
    image = MiniMagick::Image.open(@image_path)
    
    # Увеличение контраста и преобразование в черно-белое
    image.combine_options do |c|
      c.colorspace 'Gray'              # Преобразование в градации серого
      c.contrast                        # Увеличение контраста
      c.contrast                        # Еще раз для сильного эффекта
      c.normalize                       # Нормализация яркости
      c.sharpen '0x1'                   # Увеличение резкости
      c.threshold '50%'                 # Преобразование в черно-белое (бинаризация)
    end
    
    image.write(temp_path)
    temp_path
  rescue => e
    # Если обработка не удалась, используем оригинальное изображение
    Rails.logger.error "Image preprocessing failed: #{e.message}"
    @image_path
  end

  def extract_numbers(text)
    # Извлекаем все последовательности цифр
    numbers = text.scan(/\d+/)
    
    # Фильтруем: обычно номер участника от 1 до 4 цифр
    numbers.select { |n| n.length.between?(1, 4) }
           .map(&:to_i)
           .uniq
  end

  def find_participant(numbers)
    return nil if numbers.empty?
    
    # Пробуем найти участника по ID
    # Предполагается, что номер участника = его ID в системе
    participants = Request.where(id: numbers)
                         .includes(:event, :category)
    
    # Возвращаем всех найденных участников
    participants.map do |request|
      {
        id: request.id,
        name: "#{request.name} #{request.last_name}",
        email: request.email,
        phone: request.phone,
        event: request.event.title,
        category: request.category&.title,
        team: request.team,
        paid: request.paid,
        approved: request.approved
      }
    end
  end
end
