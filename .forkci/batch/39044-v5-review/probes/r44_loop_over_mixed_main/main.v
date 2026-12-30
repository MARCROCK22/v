fn main() {
	mut nums := [1, 2]
	for mut x in nums {
		for v in [7, x] {
			println(v)
		}
	}
}
