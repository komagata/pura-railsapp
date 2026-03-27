# pura-railsapp

Rails 8.1 + Active Storage sample app using **pura-image** for image processing — zero C extensions required.

## What this demonstrates

`user.avatar.variant(resize_to_limit: [100, 100])` works **without libvips or ImageMagick**.

Just `gem install` and go.

## Setup

```bash
bundle install
bin/rails db:migrate
```

## How it works

```ruby
# Gemfile
gem "image_processing"
gem "pura-image", "~> 0.2.2"
```

That's it! No initializer needed. pura-image v0.2.2+ includes a Railtie that automatically configures Active Storage to use pura-image for variant processing.

```ruby
# app/models/user.rb
class User < ApplicationRecord
  has_one_attached :avatar do |attachable|
    attachable.variant :thumb, resize_to_limit: [100, 100]
  end
end
```

## Zero configuration

- **Before (v0.1.x)**: Required manual `config/initializers/pura_image.rb`  
- **After (v0.2.2+)**: Railtie auto-configures everything

## Supported formats

JPEG, PNG, BMP, GIF, TIFF, ICO, WebP — all pure Ruby, no native dependencies.

## pura-* gem series

- [pura-image](https://github.com/komagata/pura-image) — Unified image processing
- [pura-jpeg](https://github.com/komagata/pura-jpeg) — JPEG codec
- [pura-png](https://github.com/komagata/pura-png) — PNG codec
- [pura-bmp](https://github.com/komagata/pura-bmp) — BMP codec
- [pura-gif](https://github.com/komagata/pura-gif) — GIF codec
- [pura-tiff](https://github.com/komagata/pura-tiff) — TIFF codec
- [pura-ico](https://github.com/komagata/pura-ico) — ICO codec
- [pura-webp](https://github.com/komagata/pura-webp) — WebP codec

## License

MIT