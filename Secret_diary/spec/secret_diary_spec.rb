require 'secret_diary'
require 'entry'

describe Diary do 
  let(:diary) { Diary.new }
  let(:entry) { Secrets.new }

  describe '#lock' do
    it "locks the diary" do
      expect(diary.lock).to be true
    end
  end

  describe '#unlock' do
    it "unlocks the diary" do
      expect(diary.unlock).to be false
    end

  end

  describe '#add_entry' do
    it "prevents to write an entry if locked" do
      expect { diary.add_entry(entry) }.to raise_error 'Cannot add entry, diary is locked'
    end

    it "lets you write an entry if unlocked" do
      diary.unlock
      expect diary.add_entry(entry)
      expect(diary.entries).to include (entry)
    end
     
  end

  describe '#get_entries' do
    it "prevents to get entries if locked" do
        diary = Diary.new
        expect { diary.get_entries }.to raise_error 'Cannot see entries, diary is locked'
    end

    it "lets you see your entries if unlocked" do
      diary.unlock
      expect diary.get_entries
    end
  end
end