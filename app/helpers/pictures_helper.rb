# frozen_string_literal: true

# Use <picture> HTML element to show different versions of an image,
# or when an image is combined with text in a view.
module PicturesHelper
  def picture_avatar_icon(attachment, opts = {})
    src_sym = :src
    size = opts.delete(:size) || "sm"

    opts[:class] = ["avatar", "avatar-#{size}", "flex-shrink-0", *opts.delete(:class)]

    # Files that cannot be resized (e.g. SVG) are shown as a missing avatar.
    icon = attachment.variant(:icon) if attachment&.attached? && attachment.variable?
    if icon.present?
      if (url = url_for(icon)).present?
        tag.img(src_sym => url, **opts)
      else
        content_tag(
          :span,
          **opts
        ) do
          render(IconComponent.new(:loader))
        end
      end
    else
      content_tag(
        :span,
        **opts
      ) do
        render(IconComponent.new(:user))
      end
    end
  end
end
