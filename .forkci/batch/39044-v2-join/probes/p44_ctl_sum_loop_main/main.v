type Num = int | string

fn main() {
	mut nums := [Num(1), Num('a')]
	for mut n in nums {
		if n is int {
			println(n + 1)
		}
		match n {
			int { println(n + 2) }
			string { println(n + '!') }
		}
		n = Num(5)
	}
	println(nums[1] is int)
}
