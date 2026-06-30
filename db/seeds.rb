Report.destroy_all

reports = [
  { location: "Jl. Raya Kuta near Beachwalk Mall", incident_type: "traffic_jam", description: "Bumper to bumper from McDonald's all the way to the beach roundabout. Estimated 30-40 min wait.", created_at: 25.minutes.ago },
  { location: "Jl. Sunset Road, Seminyak", incident_type: "accident", description: "Two motorbikes collided near Carrefour entrance. One lane blocked, police on scene.", created_at: 45.minutes.ago },
  { location: "Jl. Raya Ubud near Campuhan Bridge", incident_type: "traffic_jam", description: "Heavy traffic both directions, tourist buses blocking the narrow section. Walk if you can.", created_at: 1.hour.ago },
  { location: "Jl. By Pass Ngurah Rai, Sanur roundabout", incident_type: "traffic_jam", description: "Rush hour gridlock. All lanes backed up toward Denpasar. Try Jl. Hang Tuah instead.", created_at: 1.5.hours.ago },
  { location: "Jl. Raya Canggu near Canggu Club", incident_type: "road_closure", description: "Road partially closed for ceremony procession. Expect 20 min delay. Opens around 18:00.", created_at: 2.hours.ago },
  { location: "Jl. Uluwatu, Pecatu", incident_type: "accident", description: "Truck and scooter accident near Single Fin. Road partially clear but drive carefully.", created_at: 2.5.hours.ago },
  { location: "Jl. Raya Denpasar-Gilimanuk near Tabanan", incident_type: "flooding", description: "Flood water about 30cm deep after heavy rain. Most cars getting through but scooters should avoid.", created_at: 3.hours.ago },
  { location: "Jl. Bypass Ida Bagus Mantra, Gianyar", incident_type: "traffic_jam", description: "Slow moving traffic near Sidan junction. Market day causing congestion on both sides.", created_at: 3.5.hours.ago },
  { location: "Jl. Raya Seminyak near Ku De Ta", incident_type: "traffic_jam", description: "Valet parking spilling onto the road. Peak dinner hour traffic, expect 15-20 min.", created_at: 4.hours.ago },
  { location: "Jl. Monkey Forest, Ubud", incident_type: "road_closure", description: "Ogoh-ogoh parade tonight from 19:00. Road closed to vehicles until 21:30.", created_at: 5.hours.ago }
]

reports.each do |attrs|
  Report.create!(attrs)
end

puts "Seeded #{Report.count} reports."
