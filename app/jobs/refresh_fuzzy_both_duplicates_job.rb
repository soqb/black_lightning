##
# Refreshes cached_duplicates with pairs whose first and last names are both fuzzy matches.
# Users are grouped by the first letter of the name to keep the O(n²) scan manageable.
##
class RefreshFuzzyBothDuplicatesJob < ApplicationJob
  queue_as :default

  def perform
    Rails.logger.info "Starting fuzzy-both-names duplicate refresh..."

    CachedDuplicate.delete_all

    User.duplicate_fuzzy_name_pair_each do |user1, user2, years_active_cache|
      # Exact names belong in buckets 2/3 of User.find_potential_duplicates.
      next if user1.name.casecmp?(user2.name)

      bucket_type = user1.years_overlap?(user2, years_active_cache: years_active_cache) ? "overlapping" : "no_overlap"

      CachedDuplicate.create!(user1_id: user1.id, user2_id: user2.id, bucket_type: bucket_type)
      end

    Rails.logger.info "Completed: found #{CachedDuplicate.count} fuzzy-both-names duplicates"
  end
end
