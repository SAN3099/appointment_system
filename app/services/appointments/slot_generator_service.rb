class Appointments::SlotGeneratorService
  SLOT_LENGTH = 30.minutes

  def initialize(doctor, date)
    @doctor = doctor
    @date = date.to_date
  end

  def call
    availability = @doctor.availabilities.find_by(day: @date.strftime("%A"))
    return [] unless availability

    slots = generate_slots(availability.start_time, availability.end_time)
    booked_slots = booked_appointment_times

    slots.reject { |slot| booked_slots.include?(slot) }
  end

  private

  def generate_slots(start_time, end_time)
    times = []
    current = combine_date_and_time(@date, start_time)
    finish  = combine_date_and_time(@date, end_time)

    while current < finish
      times << current.strftime("%H:%M")
      current += SLOT_LENGTH
    end

    times
  end

  def booked_appointment_times
    @doctor.appointments.where(date: @date).pluck(:time)
  end

  def combine_date_and_time(date, time)
    Time.zone.parse("#{date} #{time.strftime("%H:%M")}")
  end
end
