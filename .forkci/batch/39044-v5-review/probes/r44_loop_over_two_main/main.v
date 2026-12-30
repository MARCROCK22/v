fn main() {
	mut nums := [1, 2]
	for mut x in nums {
		for v in [x, x] {
			println(v + 1)
		}
	}
}
