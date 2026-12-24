# Command-line demo for ARA 4098 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara4098"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara4098.summary(lang)
puts Ara4098.privacy_note(lang)
puts
puts "== Ideas =="
Ara4098::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara4098.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara4098.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara4098.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara4098::Task.new("venue", true), Ara4098::Task.new("cake")]
guests = [Ara4098::Guest.new("Ana", 1, true), Ara4098::Guest.new("Bob", 1)]
moments = [Ara4098::Moment.new("19:00", "arrival"), Ara4098::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara4098.tasks_done(tasks)}/#{tasks.size} (#{Ara4098.progress(Ara4098.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara4098.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara4098.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara4098.budget_share(195.5, guests.size)}"
puts Ara4098.retrospective(moments, lang)
puts Ara4098.welcome("Allyson", lang)
