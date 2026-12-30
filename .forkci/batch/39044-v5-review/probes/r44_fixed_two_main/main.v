fn main() {
	mut nums := [1, 2]
	for mut x in nums {
		f := [x, x]!
		println(f)
	}
}
