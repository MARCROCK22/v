fn show(v &u8) string {
	return unsafe { v[0].ascii_str() }
}

fn main() {
	s := 'ab'
	t := 'cd'
	mut x := unsafe { s.str }
	f := fn [mut x, s, t] () {
		old := x
		n := 1
		x = unsafe { t.str }
		println('${show(old)} ${show(x)} ${n}')
	}
	f()
	println(show(x))
}
