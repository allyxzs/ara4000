require "spec"
require "../src/ara4000"

describe Ara4000 do
  it "identifies itself in three languages" do
    Ara4000.summary("en").should contain("ARA 4000")
    Ara4000.summary("pt").should contain("ARA 4000")
    Ara4000.summary("es").should contain("ARA 4000")
  end

  it "has celebration ideas in EN, PT and ES" do
    Ara4000::IDEAS.size.should eq(4)
    Ara4000::IDEAS.each do |idea|
      idea["en"].empty?.should be_false
      idea["pt"].empty?.should be_false
      idea["es"].empty?.should be_false
    end
  end

  it "computes budget, tasks and RSVPs" do
    Ara4000.budget_total([10.0, 2.5]).should eq(12.5)
    tasks = [Ara4000::Task.new("a", true), Ara4000::Task.new("b")]
    Ara4000.tasks_done(tasks).should eq(1)
    guests = [Ara4000::Guest.new("Ana", 1, true), Ara4000::Guest.new("Bob", 2)]
    Ara4000.confirmed_count(guests).should eq(1)
    Ara4000.guests_at_table(guests, 2).size.should eq(1)
  end

  it "counts down and sorts moments" do
    today = Time.utc(2026, 12, 24)
    Ara4000.countdown_days(today, today + 7.days).should eq(7)
    moments = [Ara4000::Moment.new("20:00", "toast"), Ara4000::Moment.new("19:00", "arrival")]
    Ara4000.sorted_moments(moments).first.note.should eq("arrival")
  end

  it "searches ideas and states privacy in three languages" do
    Ara4000.search_ideas("", "en").size.should eq(4)
    Ara4000.privacy_note("en").should contain("device")
    Ara4000.privacy_note("pt").should contain("aparelho")
    Ara4000.privacy_note("es").should contain("dispositivo")
  end
end
