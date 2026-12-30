fn show(v ?voidptr) string {
	x := v or { return 'none' }
	return '${u64(x)}'
}

fn text(v voidptr) string {
	return '${u64(v)}'
}

fn main() {
	mut x := ?voidptr(voidptr(1))
	f := fn [mut x] () {
		if x != none {
			old := x
			n := 1
			println('${text(old)} ${text(x)} ${n}')
		}
		x = ?voidptr(voidptr(2))
		println(show(x))
	}
	f()
}
