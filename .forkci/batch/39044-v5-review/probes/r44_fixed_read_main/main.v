fn main() {
	mut nums := [1, 2]
	for mut x in nums {
		f := [x, x]!
		x = 9
		println(f[0] + f[1])
	}
}
