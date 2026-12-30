fn show(v ?voidptr) string {
	x := v or { return 'none' }
	return '${u64(x)}'
}

fn main() {
	mut x := ?voidptr(voidptr(1))
	f := fn [mut x] () {
		old := x
		n := 1
		x = ?voidptr(voidptr(2))
		println('${show(old)} ${show(x)} ${n}')
	}
	f()
	println(show(x))
}
