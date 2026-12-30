fn show(v chan int) string {
	return '${v.cap}'
}

fn main() {
	a := chan int{cap: 1}
	b := chan int{cap: 2}
	mut x := a
	f := fn [mut x, a, b] () {
		old := x
		n := 1
		x = b
		println('${show(old)} ${show(x)} ${n}')
	}
	f()
	println(show(x))
}
