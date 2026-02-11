def c_cipher(secret, shift)
    small_abc=('a'..'z').to_a
    big_abc=('A'..'Z').to_a
    decoded_message=""

    secret.split("").each do |character|
        if small_abc.include?(character) #checks if character in space is small, big, etc...
            old_index=small_abc.find_index(character)
            new_index=(old_index+shift)%26
            decoded_message+=small_abc[new_index]

        elsif big_abc.include?(character) #checks if character in space is big and keeps it big
            old_index=big_abc.find_index(character)
            new_index=(old_index+shift)%26
            decoded_message+=big_abc[new_index]
        else #Keeps spaces and "!" as they are
            decoded_message+=character
        end
    end #This closes loop
    decoded_message
end
puts c_cipher("Power Code Academy!",3)