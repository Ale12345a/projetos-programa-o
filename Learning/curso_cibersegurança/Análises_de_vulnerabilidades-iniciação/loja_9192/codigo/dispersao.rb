require "digest"

password = "segredo123"

puts "md5:    #{Digest::MD5.hexdigest(password)}"
puts "sha1:   #{Digest::SHA1.hexdigest(password)}"
puts "sha256: #{Digest::SHA256.hexdigest(password)}"
puts

# Outra conta, a mesma password.
puts "md5 de outra conta com a mesma password: #{Digest::MD5.hexdigest("segredo123")}"

#md5:    d780803dc31dfc3b... -> o dispersão.rb calcula o md5 da password: sai sempre este valor...
#sha1:   079801be13f5d5b7... -> ...o sha1 tambem é sempre o mesmo...
#sha256: f8a1f494e18ae43f... -> ...e o sha256 igual. não há nada de aleatório
#md5 de outra conta...: d780803dc31dfc3b... -> outra conta com a mesma password fica o MESMO valor. Quem roubar a base de dados descobre uma password e tem logo todas as iguais
