require "csv"

loop do
  puts "1 → 新規でメモを作成する / 2 → 既存のメモを編集する / 3 → プログラムを終了する"

  memo_type = gets.to_i

  if memo_type == 1
    puts "拡張子を除いたファイル名を入力してください。"
    file_name = gets.chomp

    puts "書き留めたい内容を入力してください"
    puts "完了したらCtrl + Dを押してください"
    memo_content = STDIN.read

    CSV.open("#{file_name}.csv", "w") do |csv|
      csv << [memo_content]
    end
    
    puts "保存しました！"

  elsif memo_type == 2
    puts "内容を編集するファイル名を拡張子を除いて入力してください"
    file_name = gets.chomp 
    memo_file = "#{file_name}.csv"

    if File.exist?(memo_file)
      puts "追記したい内容を入力してください"
      puts "完了したらCtrl + Dを押してください"
      memo_content = STDIN.read

      CSV.open("#{file_name}.csv", "a") do |csv|
        csv << [memo_content]
      end
      
      puts "追記しました！"
    else
      puts "エラー：そのファイルは存在しません。ファイル名を確認してください。"
    end

  elsif memo_type == 3
    puts "プログラムを終了します"
    break

  else
    puts "エラー：1か2または3を入力してください"
  end
end