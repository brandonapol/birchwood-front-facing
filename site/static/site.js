const seasonalImage = (month) =>
  [11, 0, 1].includes(month) ? 'snow_birch'
  : month <= 4 ? 'birch_stack'
  : month <= 7 ? 'summer_sun_birch'
  : 'fall_birch_2'

const today = new Date()
const hero = document.getElementById('hero')
const year = document.getElementById('year')

if (hero) hero.src = `/images/${seasonalImage(today.getMonth())}.jpeg`
if (year) year.textContent = String(today.getFullYear())
