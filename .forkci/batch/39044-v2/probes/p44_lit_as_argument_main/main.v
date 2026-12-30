fn show(a []int) {
	println(a)
}

fn total(a ...int) int {
	mut t := 0
	for v in a {
		t += v
	}
	return t
}

fn main() {
	mut a := [1, 2]
	for mut x in a {
		show([x])
		println(total(x, 1))
		l := [x]
		println(l)
		println(typeof(l).name)
	}
}
