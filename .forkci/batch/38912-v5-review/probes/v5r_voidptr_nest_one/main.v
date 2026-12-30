fn show(v voidptr) string {
	return '${u64(v)}'
}

fn main() {
	mut x := voidptr(1)
	f := fn [mut x] () {
		g := fn [mut x] () {
			old := x
			n := 1
			x = voidptr(2)
			println('${show(old)} ${show(x)} ${n}')
		}
		g()
	}
	f()
}
