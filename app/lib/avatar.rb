# frozen_string_literal: true

module Avatar
  extend ActiveSupport::Concern

  included do
    has_one_attached :avatar do |attachable|
      attachable.variant(:icon, resize_to_fill: [144, 144], preprocessed: true)
      attachable.variant(:medium, resize_to_fill: [450, 450], preprocessed: true)
    end

    validate :avatar_must_be_resizable_image
  end

  # Avatars are shown only through resized variants, so a file that cannot be resized
  # (e.g. SVG) must be treated as missing, otherwise rendering raises InvariableError.
  def avatar_variable?
    avatar.attached? && avatar.variable?
  end

  private

  def avatar_must_be_resizable_image
    return if !avatar.attached? || avatar.variable?

    errors.add(:avatar, :invalid_image_format)
  end
end
