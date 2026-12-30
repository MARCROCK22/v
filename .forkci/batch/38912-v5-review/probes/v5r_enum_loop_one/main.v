enum Color {
	red
	blue
}

fn show(v Color) string {
	return '${v}'
}

fn main() {
	mut xs := [Color.red]
	for mut x in xs {
		old := x
		n := 1
		x = Color.blue
		println('${show(old)} ${show(x)} ${n}')
	}
	println(show(xs[0]))
}
