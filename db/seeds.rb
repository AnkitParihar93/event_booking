# db/seeds.rb

require "open-uri"

Event.destroy_all

  events = [

    {
      title: "Concert Night",
      description: "Live music concert with famous bands",
      location: "City Hall, Mumbai, India",
      starts_at: "2026-06-15 19:00:00",
      ends_at: "2026-06-15 22:00:00",
      total_seats: 100,
      available_seats: 100,
      price: 50.0,
      status: "published",
      image_url: "https://picsum.photos/1200/675?random=1"
    },

    {
      title: "Tech Conference",
      description: "Annual technology conference",
      location: "Tech Park, Bangalore, India",
      starts_at: "2026-07-01 10:00:00",
      ends_at: "2026-07-01 18:00:00",
      total_seats: 120,
      available_seats: 120,
      price: 120.0,
      status: "published",
      image_url: "https://picsum.photos/1200/675?random=2"
    },

    {
      title: "Startup Meetup",
      description: "Networking event for startups",
      location: "Business Hub, Mumbai, India",
      starts_at: "2026-07-10 17:00:00",
      ends_at: "2026-07-10 20:00:00",
      total_seats: 80,
      available_seats: 80,
      price: 20.0,
      status: "published",
      image_url: "https://picsum.photos/1200/675?random=3"
    },

    {
      title: "Food Festival",
      description: "Taste food from around the world",
      location: "Bandra, Mumbai, India",
      starts_at: "2026-08-05 12:00:00",
      ends_at: "2026-08-05 23:00:00",
      total_seats: 100,
      available_seats: 100,
      price: 15.0,
      status: "published",
      image_url: "https://picsum.photos/1200/675?random=4"
    },

    {
      title: "Comedy Show",
      description: "Stand-up comedy night",
      location: "Bandra, Mumbai, India",
      starts_at: "2026-08-12 20:00:00",
      ends_at: "2026-08-12 22:30:00",
      total_seats: 100,
      available_seats: 100,
      price: 35.0,
      status: "published",
      image_url: "https://picsum.photos/1200/675?random=5"
    },

    {
      title: "Gaming Tournament",
      description: "Esports championship battle",
      location: "Bandra, Mumbai, India",
      starts_at: "2026-09-01 09:00:00",
      ends_at: "2026-09-01 21:00:00",
      total_seats: 100,
      available_seats: 100,
      price: 60.0,
      status: "published",
      image_url: "https://picsum.photos/1200/675?random=6"
    },

    {
      title: "Art Exhibition",
      description: "Modern art showcase",
      location: "Bandra, Mumbai, India",
      starts_at: "2026-09-15 11:00:00",
      ends_at: "2026-09-15 18:00:00",
      total_seats: 50,
      available_seats: 50,
      price: 25.0,
      status: "published",
      image_url: "https://picsum.photos/1200/675?random=7"
    },

    {
      title: "Fitness Workshop",
      description: "Health and fitness training",
      location: "Rishikesh, Uttarakhand, India",
      starts_at: "2026-10-01 07:00:00",
      ends_at: "2026-10-01 12:00:00",
      total_seats: 70,
      available_seats: 70,
      price: 40.0,
      status: "published",
      image_url: "https://picsum.photos/1200/675?random=8"
    },

    {
      title: "Yoga Retreat",
      description: "Relaxing yoga experience",
      location: "Rishikesh, Uttarakhand, India",
      starts_at: "2026-10-10 06:00:00",
      ends_at: "2026-10-10 16:00:00",
      total_seats: 50,
      available_seats: 50,
      price: 80.0,
      status: "published",
      image_url: "https://picsum.photos/1200/675?random=9"
    },

    {
      title: "Business Seminar",
      description: "Leadership and growth seminar",
      location: "Bandra, Mumbai, India",
      starts_at: "2026-10-20 09:00:00",
      ends_at: "2026-10-20 17:00:00",
      total_seats: 80,
      available_seats: 80,
      price: 100.0,
      status: "published",
      image_url: "https://picsum.photos/1200/675?random=10"
    },

    {
      title: "Photography Walk",
      description: "Outdoor photography session",
      location: "Kolkata, India",
      starts_at: "2026-11-05 08:00:00",
      ends_at: "2026-11-05 13:00:00",
      total_seats: 40,
      available_seats: 40,
      price: 18.0,
      status: "published",
      image_url: "https://picsum.photos/1200/675?random=11"
    },

    {
      title: "Movie Premiere",
      description: "Exclusive movie launch event",
      location: "Mumbai, India",
      starts_at: "2026-11-12 19:00:00",
      ends_at: "2026-11-12 23:00:00",
      total_seats: 250,
      available_seats: 250,
      price: 70.0,
      status: "published",
      image_url: "https://picsum.photos/1200/675?random=12"
    },

    {
      title: "Coding Bootcamp",
      description: "Full-day coding workshop",
      location: "Bangalore, India",
      starts_at: "2026-11-20 09:00:00",
      ends_at: "2026-11-20 19:00:00",
      total_seats: 90,
      available_seats: 90,
      price: 150.0,
      status: "published",
      image_url: "https://picsum.photos/1200/675?random=13"
    },

    {
      title: "Dance Competition",
      description: "National dance battle",
      location: "Mumbai, India",
      starts_at: "2026-12-01 15:00:00",
      ends_at: "2026-12-01 22:00:00",
      total_seats: 50,
      available_seats: 50,
      price: 45.0,
      status: "published",
      image_url: "https://picsum.photos/1200/675?random=14"
    },

    {
      title: "New Year Bash",
      description: "Celebrate new year with DJ night",
      location: "Mumbai, India",
      starts_at: "2026-12-31 20:00:00",
      ends_at: "2027-01-01 02:00:00",
      total_seats: 50,
      available_seats: 50,
      price: 200.0,
      status: "published",
      image_url: "https://picsum.photos/1200/675?random=15"
    }
  ]
  
    events.each do |event_data|
      event = Event.create!(event_data)

    sleep(1)

    begin

      if event.image_url.present?
        file = URI.open(event.image_url)
        event.image.attach(
          io: file,
          filename: "#{event.title.parameterize}.jpg",
          content_type: "image/jpeg"
        )
        puts "Image attached for #{event.title}"

      else
        puts "No image_url for #{event.title}"
      end

    rescue => e

      puts "Image failed for #{event.title}"
      puts e.message

    end
  end

puts "Events created successfully!"