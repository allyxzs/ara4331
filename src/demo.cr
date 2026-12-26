# Command-line demo for ARA 4331 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara4331"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara4331.summary(lang)
puts Ara4331.privacy_note(lang)
puts
puts "== Ideas =="
Ara4331::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara4331.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara4331.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara4331.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara4331::Task.new("venue", true), Ara4331::Task.new("cake")]
guests = [Ara4331::Guest.new("Ana", 1, true), Ara4331::Guest.new("Bob", 1)]
moments = [Ara4331::Moment.new("19:00", "arrival"), Ara4331::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara4331.tasks_done(tasks)}/#{tasks.size} (#{Ara4331.progress(Ara4331.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara4331.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara4331.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara4331.budget_share(195.5, guests.size)}"
puts Ara4331.retrospective(moments, lang)
puts Ara4331.welcome("Allyson", lang)
