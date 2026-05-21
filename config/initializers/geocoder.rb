Geocoder.configure(

  lookup: :nominatim,

  http_headers: {
    "User-Agent" => "event-booking-app"
  },

  timeout: 5,
  units: :km
)