# Command-line demo for ARA 4427 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara4427"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara4427.summary(lang)
puts Ara4427.privacy_note(lang)
puts
puts "== Ideas =="
Ara4427::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara4427.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara4427.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara4427.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara4427::Task.new("venue", true), Ara4427::Task.new("cake")]
guests = [Ara4427::Guest.new("Ana", 1, true), Ara4427::Guest.new("Bob", 1)]
moments = [Ara4427::Moment.new("19:00", "arrival"), Ara4427::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara4427.tasks_done(tasks)}/#{tasks.size} (#{Ara4427.progress(Ara4427.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara4427.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara4427.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara4427.budget_share(195.5, guests.size)}"
puts Ara4427.retrospective(moments, lang)
puts Ara4427.welcome("Allyson", lang)
