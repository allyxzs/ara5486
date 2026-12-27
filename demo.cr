# Command-line demo for ARA 5486 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5486"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5486.summary(lang)
puts Ara5486.privacy_note(lang)
puts
puts "== Ideas =="
Ara5486::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5486.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5486.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5486.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5486::Task.new("venue", true), Ara5486::Task.new("cake")]
guests = [Ara5486::Guest.new("Ana", 1, true), Ara5486::Guest.new("Bob", 1)]
moments = [Ara5486::Moment.new("19:00", "arrival"), Ara5486::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5486.tasks_done(tasks)}/#{tasks.size} (#{Ara5486.progress(Ara5486.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5486.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5486.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5486.budget_share(195.5, guests.size)}"
puts Ara5486.retrospective(moments, lang)
puts Ara5486.welcome("Allyson", lang)
