import nums

fn main() {
	nums.show()
	println(nums.saved)
	println('${nums.saved} ${nums.saved[1]}')
	for x in nums.saved {
		println(x)
	}
	y := nums.saved
	println(y.len)
}
