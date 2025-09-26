require_relative "config/environment"

def menu
  puts "\n=== Student Course Management ==="
  puts "1. Create Student"
  puts "2. List Students"
  puts "3. Create Course"
  puts "4. List Courses"
  puts "5. Enroll Student in Course"
  puts "6. List Enrollments"
  puts "7. Find Courses by Student"
  puts "8. Find Students by Course"
  puts "9. Exit"
  print "Enter choice: "
end

loop do
  menu
  choice = gets.chomp.to_i

  case choice
  when 1
    print "Enter student name: "
    name = gets.chomp
    print "Enter student email: "
    email = gets.chomp
    @student = Student.create(name:, email:)
    puts @student.persisted? ? "Student create successfully!" : @student.errors.full_messages

  when 2
    Student.all.each { |s| puts "#{s.id} - #{s.name} (#{s.email})" }

  when 3
    print "Enter course title: "
    title = gets.chomp
    print "Enter course code: "
    code = gets.chomp
    @course = Course.create(title:, code:)
    puts @course.persisted? ? "Course create successfully!" : @course.errors.full_messages

  when 4
    Course.all.each { |c| puts "#{c.id} - #{c.title} (#{c.code})" }

  when 5
    print "Enter student ID: "
    sid = gets.chomp.to_i
    print "Enter course ID: "
    cid = gets.chomp.to_i
    @enrollment = Enrollment.create(student_id: sid, course_id: cid)
    puts @enrollment.persisted? ? "Enrolled!" : @enrollment.errors.full_messages

  when 6
    Enrollment.includes(:student, :course).all.each do |e|
      puts "#{e.student.name} enrolled in #{e.course.title}"
    end

  when 7
    print "Enter student ID: "
    sid = gets.chomp.to_i
    @student = Student.find_by(id: sid)
    if @student.present?
      puts "Courses for #{@student.name}:"
      @student.courses.each { |c| puts c.title }
    else
      puts "Student not found."
    end

  when 8
    print "Enter course ID: "
    cid = gets.chomp.to_i
    @course = Course.find_by(id: cid)
    if @course.present?
      puts "Students in #{@course.title}:"
      @course.students.each { |s| puts s.name }
    else
      puts "Course not found."
    end

  when 9
    puts "Goodbye!"
    break
  else
    puts "Invalid choice."
  end
end
