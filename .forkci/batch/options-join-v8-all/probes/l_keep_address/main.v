fn main() {
	mut list := [voidptr(1), voidptr(2)]
	mut last := unsafe { &voidptr(nil) }
	for mut p in list {
		unsafe {
			last = &p
		}
	}
	println(u64(unsafe { *last }))
}
