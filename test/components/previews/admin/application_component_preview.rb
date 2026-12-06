class Admin::ApplicationComponentPreview < ViewComponent::Preview
  private

  def sample_user
    User.where.not(name: [ nil, "" ]).first || User.first!
  end
end
