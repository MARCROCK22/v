fn main() {
	mut nums := [1, 2]
	for mut x in nums {
		for i, v in [x, x] {
			println(i * 10 + v)
		}
	}
}
