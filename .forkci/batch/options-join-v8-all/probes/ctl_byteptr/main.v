fn run(mut p byteptr, other byteptr) {
	p = other
}

fn main() {
	bytes := [u8(7), 8]!
	mut p := unsafe { byteptr(&bytes[0]) }
	run(mut p, unsafe { byteptr(&bytes[1]) })
	println(unsafe { p[0] })
}
