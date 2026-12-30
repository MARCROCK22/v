fn read(p voidptr) int {
	return unsafe { *(&int(p)) }
}

fn main() {
	mut l := [1, 2]!
	mut ps := map[string]voidptr{}
	ps['l'] = unsafe { voidptr(l) }
	l[0] = 3
	println(read(ps['l'] or { return }))
	println(l == [3, 2]!)
}
