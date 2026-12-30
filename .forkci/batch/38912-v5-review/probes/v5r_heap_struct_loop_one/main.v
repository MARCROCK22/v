@[heap]
struct Big {
	n int
}

fn show(v Big) string {
	return '${v.n}'
}

fn main() {
	mut xs := [Big{1}]
	for mut x in xs {
		old := x
		n := 1
		x = Big{2}
		println('${show(old)} ${show(x)} ${n}')
	}
	println(show(xs[0]))
}
