fn main() {
	mut a := [1, 2]
	for mut x in a {
		println(x + 1)
		println(x * 2)
		println(-x)
		println(x == 1)
		y := x + 1
		println(y)
		x++
		x += 2
		x = x * 2
	}
	println(a)
	mut fs := [0.5]
	for mut f in fs {
		println(f + 1)
		println(f + f)
	}
}
