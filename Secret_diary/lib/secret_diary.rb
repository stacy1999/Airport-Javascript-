class Diary
  attr_reader :entries

  def initialize
    @locked = true
    @entries = []
  end

  def lock
    @locked = true
  end

  def unlock
    @locked = false
  end

  def add_entry(entry)
    raise 'Cannot add entry, diary is locked' if @locked
    @entries.push(entry)
    
  end

  def get_entries
    raise 'Cannot see entries, diary is locked' if @locked
    @entries
  end

end 