fn show(v ?voidptr) string {
	x := v or { return 'none' }
	return '${u64(x)}'
}

fn main() {
	mut xs := [?voidptr(voidptr(1))]
	for mut x in xs {
		old := x
		n := 1
		x = ?voidptr(voidptr(2))
		println('${show(old)} ${show(x)} ${n}')
	}
	println(show(xs[0]))
}
