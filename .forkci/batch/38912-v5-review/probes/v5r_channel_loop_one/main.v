fn show(v chan int) string {
	return '${v.cap}'
}

fn main() {
	a := chan int{cap: 1}
	b := chan int{cap: 2}
	mut xs := [a]
	for mut x in xs {
		old := x
		n := 1
		x = b
		println('${show(old)} ${show(x)} ${n}')
	}
	println(show(xs[0]))
}
