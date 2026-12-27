# Command-line demo for ARA 5258 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5258"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5258.summary(lang)
puts Ara5258.privacy_note(lang)
puts
puts "== Ideas =="
Ara5258::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5258.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5258.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5258.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5258::Task.new("venue", true), Ara5258::Task.new("cake")]
guests = [Ara5258::Guest.new("Ana", 1, true), Ara5258::Guest.new("Bob", 1)]
moments = [Ara5258::Moment.new("19:00", "arrival"), Ara5258::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5258.tasks_done(tasks)}/#{tasks.size} (#{Ara5258.progress(Ara5258.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5258.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5258.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5258.budget_share(195.5, guests.size)}"
puts Ara5258.retrospective(moments, lang)
puts Ara5258.welcome("Allyson", lang)
