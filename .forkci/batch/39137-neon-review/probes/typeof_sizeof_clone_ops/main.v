fn make_nums() [3]int {
	return [4, 5, 6]!
}

const nums = make_nums()
const nums_copy = nums

fn main() {
	println(typeof(nums).name)
	println(sizeof(nums) == sizeof([3]int))
	println(nums.len)
	println(nums == [4, 5, 6]!)
	println(nums.contains(5))
	println(nums.index(6))
	println(nums.first())
	println(nums.last())
	println('${nums[1..]}')
	println('${nums.clone()}')
	println('${nums_copy}')
}
