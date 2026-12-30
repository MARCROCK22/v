fn main() {
	mut nums := [1, 2]
	for mut x in nums {
		x *= 10
		y := x
		println([y])
	}
}
