# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end

# def mean(nums)
# 	sum = nums.reduce(:+)
# 	(sum.to_f / nums.length).round(1)
# end

# puts mean([1, 6, 6, 7, 8, 8, 9, 10, 10])

# def get_extension(arr)
# 	arr.map do |e|
#         e.split(" . ")
#     end
# end

# get_extension(["code.html", "code.css"])




# num = [3,4,5,9,12,15,19]
# target = 9
# output = [1,2]

def two_sum(nums, target)
    hash = {}

    nums.each_with_index do |num, index|
        complement = target - num
        return [hash[complement], index] if hash.key?(complement)
        
        hash[num] = index
    end
end

num = [3, 4, 5, 9, 12, 15, 19]
target = 9
output = two_sum(num, target)
puts output.inspect