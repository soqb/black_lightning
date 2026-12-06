class Tasks::Logic::Users
  def self.clean_up_personal_info
    users = User.not_consented.where.not(phone_number: nil)

    users.each do |user|
      user.phone_number = nil
      Rails.logger.info "#{user.name}: Cleared phone number"

      unless user.save
        # simplecov:disable
        Rails.logger.warn "WARNING: Could not save #{user.name}"
        # simplecov:enable
      end
    end

    users.size
  end
end
