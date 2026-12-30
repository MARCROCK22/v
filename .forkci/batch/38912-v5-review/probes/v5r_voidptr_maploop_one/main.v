fn show(v voidptr) string {
	return '${u64(v)}'
}

fn main() {
	mut xs := {
		'k': voidptr(1)
	}
	for _, mut x in xs {
		old := x
		n := 1
		x = voidptr(2)
		println('${show(old)} ${show(x)} ${n}')
	}
}
