# Command-line demo for ARA 5791 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5791"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5791.summary(lang)
puts Ara5791.privacy_note(lang)
puts
puts "== Ideas =="
Ara5791::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5791.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5791.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5791.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5791::Task.new("venue", true), Ara5791::Task.new("cake")]
guests = [Ara5791::Guest.new("Ana", 1, true), Ara5791::Guest.new("Bob", 1)]
moments = [Ara5791::Moment.new("19:00", "arrival"), Ara5791::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5791.tasks_done(tasks)}/#{tasks.size} (#{Ara5791.progress(Ara5791.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5791.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5791.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5791.budget_share(195.5, guests.size)}"
puts Ara5791.retrospective(moments, lang)
puts Ara5791.welcome("Allyson", lang)
