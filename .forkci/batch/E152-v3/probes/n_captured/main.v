fn read(p voidptr) int {
	return unsafe { *(&int(p)) }
}

fn main() {
	mut p := voidptr(1)
	run := fn [mut p] () int {
		mut x := 5
		p = &x
		x = 6
		seen := read(p)
		p = unsafe { nil }
		return seen
	}
	println(run())
	println(run())
	println(u64(p))
}
