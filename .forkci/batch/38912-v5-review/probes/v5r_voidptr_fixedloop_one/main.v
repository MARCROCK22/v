fn show(v voidptr) string {
	return '${u64(v)}'
}

fn main() {
	mut xs := [voidptr(1)]!
	for mut x in xs {
		old := x
		n := 1
		x = voidptr(2)
		println('${show(old)} ${show(x)} ${n}')
	}
	println(show(xs[0]))
}
