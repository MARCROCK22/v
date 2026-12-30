fn show(v &u8) string {
	return unsafe { v[0].ascii_str() }
}

fn main() {
	s := 'ab'
	t := 'cd'
	mut xs := [unsafe { s.str }]
	for mut x in xs {
		old := x
		n := 1
		x = unsafe { t.str }
		println('${show(old)} ${show(x)} ${n}')
	}
	println(show(xs[0]))
}
