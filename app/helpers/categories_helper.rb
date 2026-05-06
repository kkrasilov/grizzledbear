module CategoriesHelper
  def category_options_for_select(categories)
    [["-- Выберите категорию --", ""]] + categories.map do |cat|
      ["#{cat.smile} #{cat.title} (#{cat.age}) — #{cat.price} ₽", cat.id]
    end
  end

  def category_title_for_requests(categories)
    categories.map { [_1.id, "#{_1.title} (#{_1.age})"] }.to_h
  end
end
