fn main() {
	mut a := [1, 2]
	for mut x in a {
		y := -x
		z := ~x
		println(y + 1)
		println(z)
		println([-x, +x])
	}
	mut fs := [0.5]
	for mut f in fs {
		println(-f)
	}
}
