module HitCounter
  private def increment_hit_counter
    Rails.cache.increment(:total_page_hits, 1, initial: 0)
  end
end
