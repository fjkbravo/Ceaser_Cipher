def c_cipher(secret, shift)
    small_abc=('a'..'z').to_a
    big_abc=('A'..'Z').to_a
    
secret.chars.map do |character|
    if small_abc.include?(character)
        small_abc[(small_abc.find_index(character)+shift)%26]
    elsif big_abc.include?(character)
        big_abc[(big_abc.find_index(character)+shift)%26]
    else
        character
    end
end.join
end

puts c_cipher("Power Code Academy!",3)
