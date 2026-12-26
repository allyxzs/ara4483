# Command-line demo for ARA 4483 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara4483"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara4483.summary(lang)
puts Ara4483.privacy_note(lang)
puts
puts "== Ideas =="
Ara4483::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara4483.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara4483.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara4483.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara4483::Task.new("venue", true), Ara4483::Task.new("cake")]
guests = [Ara4483::Guest.new("Ana", 1, true), Ara4483::Guest.new("Bob", 1)]
moments = [Ara4483::Moment.new("19:00", "arrival"), Ara4483::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara4483.tasks_done(tasks)}/#{tasks.size} (#{Ara4483.progress(Ara4483.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara4483.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara4483.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara4483.budget_share(195.5, guests.size)}"
puts Ara4483.retrospective(moments, lang)
puts Ara4483.welcome("Allyson", lang)
