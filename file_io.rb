# Ruby 文件操作演示

require 'fileutils'

# 写入文件
File.open('output.txt', 'w') do |f|
  f.write("Hello from Ruby!\n")
  f.write("Line 2\n")
  f.write("Line 3\n")
end
puts "File written successfully!"

# 读取整个文件
puts "\n--- Read whole file ---"
content = File.read('output.txt')
puts content

# 逐行读取
puts "--- Read line by line ---"
File.foreach('output.txt') do |line|
  puts "Line: #{line}"
end

# 使用 each_line
puts "\n--- Using each_line ---"
File.open('output.txt', 'r') do |f|
  f.each_line.with_index do |line, i|
    puts "#{i}: #{line}"
  end
end

# 追加模式
puts "\n--- Append mode ---"
File.open('output.txt', 'a') do |f|
  f.write("Appended line\n")
  f.puts "Another line"
end
puts "File appended!"

# 读取追加后的内容
puts "\n--- After append ---"
File.readlines('output.txt').each { |line| puts line }

# 文件测试操作
puts "\n--- File test ---"
if File.exist?('output.txt')
  puts "File exists"
  puts "Size: #{File.size('output.txt')} bytes"
  puts "Readable: #{File.readable?('output.txt')}"
  puts "Writable: #{File.writable?('output.txt')}"
  puts "Modified: #{File.mtime('output.txt')}"
end

# 文件路径操作
puts "\n--- Path operations ---"
path = '/path/to/file.txt'
puts "Basename: #{File.basename(path)}"
puts "Dirname: #{File.dirname(path)}"
puts "Extname: #{File.extname(path)}"

# 使用 Dir 操作目录
puts "\n--- Dir operations ---"
Dir.mkdir('test_dir') unless Dir.exist?('test_dir')
File.write('test_dir/test.txt', 'test content')
puts "Files in test_dir: #{Dir.entries('test_dir').reject { |e| e.start_with?('.') }}"

# 清理
File.delete('output.txt')
FileUtils.rm_rf('test_dir')
puts "\nTemp files cleaned up!"
