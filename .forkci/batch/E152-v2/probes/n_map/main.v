fn run(mut p voidptr) {
	mut m := {
		'a': 1
	}
	p = &m
	m['b'] = 2
	println(m)
	println(unsafe { (&map[string]int(p)).len })
	p = unsafe { nil }
}

fn main() {
	mut p := voidptr(1)
	run(mut p)
	println(isnil(p))
}
