# Command-line demo for ARA 5605 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5605"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5605.summary(lang)
puts Ara5605.privacy_note(lang)
puts
puts "== Ideas =="
Ara5605::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5605.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5605.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5605.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5605::Task.new("venue", true), Ara5605::Task.new("cake")]
guests = [Ara5605::Guest.new("Ana", 1, true), Ara5605::Guest.new("Bob", 1)]
moments = [Ara5605::Moment.new("19:00", "arrival"), Ara5605::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5605.tasks_done(tasks)}/#{tasks.size} (#{Ara5605.progress(Ara5605.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5605.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5605.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5605.budget_share(195.5, guests.size)}"
puts Ara5605.retrospective(moments, lang)
puts Ara5605.welcome("Allyson", lang)
