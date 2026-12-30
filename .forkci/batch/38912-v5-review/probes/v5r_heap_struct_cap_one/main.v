@[heap]
struct Big {
	n int
}

fn show(v Big) string {
	return '${v.n}'
}

fn main() {
	mut x := Big{1}
	f := fn [mut x] () {
		old := x
		n := 1
		x = Big{2}
		println('${show(old)} ${show(x)} ${n}')
	}
	f()
	println(show(x))
}
