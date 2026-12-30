fn read(p voidptr) int {
	return unsafe { *(&int(p)) }
}

fn main() {
	mut x := 1
	mut by_name := {
		'a': voidptr(1)
	}
	for _, mut p in by_name {
		p = &x
	}
	x = 4
	println(read(by_name['a'] or { unsafe { nil } }))
}
