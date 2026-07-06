module UsersHelper

  def gravatar_for(user, size: 80, **options)
    email_address = user.email.downcase
    hash = Digest::MD5.hexdigest(email_address)
    gravatar_url = "https://secure.gravatar.com/avatar/#{hash}?s=#{size}"
    
    # Menggabungkan class bawaan 'gravatar' dengan class tambahan dari user
    options[:class] = "gravatar #{options[:class]}"
    image_tag(gravatar_url, alt: user.name, **options)
  end
  
end
