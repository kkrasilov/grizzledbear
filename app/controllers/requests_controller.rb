class RequestsController < ApplicationController
  def index
    @riders = [
      {
        title: 'Юноши и Девочки',
        age: '9-12 лет',
        lap: '1 круг (3-5 км)',
        price: '400',
        price_max: '500',
        color: 'blue',
        image: 'blue.png'
      },
      {
        title: 'Юниоры и Юниорки',
        age: '13–15 лет',
        lap: '2 круга (6-10 км)',
        price: '400',
        price_max: '500',
        color: 'black',
        image: 'black.png'
      },
      {
        title: 'Девушки',
        age: '16–35 лет',
        lap: '2 круга (6-10 км)',
        price: '700',
        price_max: '800',
        color: 'pink',
        image: 'pink.png'
      },
      {
        title: 'Леди',
        age: '36+ лет',
        lap: '2 круга (6-10 км)',
        price: '700',
        price_max: '800',
        color: 'red',
        image: 'red.png'
      },
      {
        title: 'Мужчины',
        age: '16–39 лет',
        lap: '3 круга (9-15 км)',
        price: '700',
        price_max: '800',
        color: 'orange',
        image: 'orange.png'
      },
      {
        title: 'Ветераны',
        age: '40+ лет',
        lap: '3 круга (9-15 км)',
        price: '700',
        price_max: '800',
        color: 'blue',
        image: 'blue_old.png'
      },
      {
        title: 'Спорт',
        age: '16+ лет',
        lap: '3 круга (9-15 км)',
        price: '700',
        price_max: '800',
        color: 'green',
        image: 'green.png'
      }
    ]
  end
end
