enum Color {
	red
	blue
}

fn show(v Color) string {
	return '${v}'
}

fn main() {
	mut x := Color.red
	f := fn [mut x] () {
		old, n := x, 1
		x = Color.blue
		println('${show(old)} ${show(x)} ${n}')
	}
	f()
	println(show(x))
}
