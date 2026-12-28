# Command-line demo for ARA 5792 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5792"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5792.summary(lang)
puts Ara5792.privacy_note(lang)
puts
puts "== Ideas =="
Ara5792::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5792.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5792.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5792.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5792::Task.new("venue", true), Ara5792::Task.new("cake")]
guests = [Ara5792::Guest.new("Ana", 1, true), Ara5792::Guest.new("Bob", 1)]
moments = [Ara5792::Moment.new("19:00", "arrival"), Ara5792::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5792.tasks_done(tasks)}/#{tasks.size} (#{Ara5792.progress(Ara5792.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5792.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5792.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5792.budget_share(195.5, guests.size)}"
puts Ara5792.retrospective(moments, lang)
puts Ara5792.welcome("Allyson", lang)
