# Command-line demo for ARA 5426 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5426"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5426.summary(lang)
puts Ara5426.privacy_note(lang)
puts
puts "== Ideas =="
Ara5426::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5426.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5426.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5426.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5426::Task.new("venue", true), Ara5426::Task.new("cake")]
guests = [Ara5426::Guest.new("Ana", 1, true), Ara5426::Guest.new("Bob", 1)]
moments = [Ara5426::Moment.new("19:00", "arrival"), Ara5426::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5426.tasks_done(tasks)}/#{tasks.size} (#{Ara5426.progress(Ara5426.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5426.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5426.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5426.budget_share(195.5, guests.size)}"
puts Ara5426.retrospective(moments, lang)
puts Ara5426.welcome("Allyson", lang)
