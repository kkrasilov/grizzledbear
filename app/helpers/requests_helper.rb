module RequestsHelper
  CATEGORY_TITLES = {
    'junior_9_12' => '👦👧 Юноши и Девочки (9–12 лет)',
    'junior_13_15' => '🧑 Юниоры и Юниорки (13–15 лет)',
    'men_16_39' => '🚹 Мужчины (16–39 лет)',
    'veterans_40' => '🧔 Ветераны (40+ лет)',
    'women_16_35' => '🚺 Девушки (16–35 лет)',
    'lady_36' => '👩 Леди (36+ лет)',
    'sport_16' => '🔥 Спорт (16+ лет, опытные)'
  }.freeze

  CATEGORY_TITLES_WITHOUT_SMILES = {
    'junior_9_12' => 'Юноши и Девочки',
    'junior_13_15' => 'Юниоры и Юниорки (13–15 лет)',
    'men_16_39' => 'Мужчины (16–39 лет)',
    'veterans_40' => 'Ветераны (40+ лет)',
    'women_16_35' => 'Девушки (16–35 лет)',
    'lady_36' => 'Леди (36+ лет)',
    'sport_16' => 'Спорт (16+ лет, опытные)'
  }.freeze

  CATEGORY_TITLES_WITHOUT_COLORS = {
    "junior_9_12"=>"blue",
    "junior_13_15"=>"black",
    "women_16_35"=>"pink",
    "lady_36"=>"red",
    "men_16_39"=>"orange",
    "veterans_40"=>"blue",
    "sport_16"=>"red"
  }.freeze

  def localized_category(category_key)
    CATEGORY_TITLES[category_key] || category_key
  end

  def category_options_for_select
    CATEGORY_TITLES.map { |key, title| [title, key] }
  end
end
