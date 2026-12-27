# Command-line demo for ARA 5370 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5370"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5370.summary(lang)
puts Ara5370.privacy_note(lang)
puts
puts "== Ideas =="
Ara5370::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5370.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5370.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5370.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5370::Task.new("venue", true), Ara5370::Task.new("cake")]
guests = [Ara5370::Guest.new("Ana", 1, true), Ara5370::Guest.new("Bob", 1)]
moments = [Ara5370::Moment.new("19:00", "arrival"), Ara5370::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5370.tasks_done(tasks)}/#{tasks.size} (#{Ara5370.progress(Ara5370.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5370.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5370.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5370.budget_share(195.5, guests.size)}"
puts Ara5370.retrospective(moments, lang)
puts Ara5370.welcome("Allyson", lang)
