admin = User.find_or_create_by!(email: "admin@example.com") do |u|
  u.fName = "Admin"
  u.lName = "User"
  u.password = "password"
  u.password_confirmation = "password"
  u.admin = true
end

patient = User.find_or_create_by!(email: "patient@example.com") do |u|
  u.fName = "Jane"
  u.lName = "Doe"
  u.password = "password"
  u.password_confirmation = "password"
  u.admin = false
end

dr_smith = Doctor.find_or_create_by!(name: "Dr. Smith", specialty: "General Medicine")
dr_jones = Doctor.find_or_create_by!(name: "Dr. Jones", specialty: "Pediatrics")
dr_lee   = Doctor.find_or_create_by!(name: "Dr. Lee", specialty: "Dermatology")

[dr_smith, dr_jones, dr_lee].each do |doctor|
  (0..6).each do |day_offset|
    date = Date.today + day_offset
    doctor.schedules.find_or_create_by!(date: date, start_time: "09:00", end_time: "10:00")
    doctor.schedules.find_or_create_by!(date: date, start_time: "10:00", end_time: "11:00")
    doctor.schedules.find_or_create_by!(date: date, start_time: "14:00", end_time: "15:00")
  end
end

schedule = dr_smith.schedules.where("date >= ?", Date.tomorrow).order(:date).first
if schedule && patient.appointments.where(schedule: schedule).empty?
  patient.appointments.create!(
    schedule: schedule,
    reason: "Routine checkup",
    contact_number: "09171234567",
    status: :pending
  )
end
