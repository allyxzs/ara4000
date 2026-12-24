# Command-line demo for ARA 4000 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara4000"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara4000.summary(lang)
puts Ara4000.privacy_note(lang)
puts
puts "== Ideas =="
Ara4000::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara4000.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara4000.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara4000.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara4000::Task.new("venue", true), Ara4000::Task.new("cake")]
guests = [Ara4000::Guest.new("Ana", 1, true), Ara4000::Guest.new("Bob", 1)]
moments = [Ara4000::Moment.new("19:00", "arrival"), Ara4000::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara4000.tasks_done(tasks)}/#{tasks.size} (#{Ara4000.progress(Ara4000.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara4000.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara4000.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara4000.budget_share(195.5, guests.size)}"
puts Ara4000.retrospective(moments, lang)
puts Ara4000.welcome("Allyson", lang)
