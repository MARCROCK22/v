fn main() {
	a := [1, 2]!
	mut b := [0, 0]!
	unsafe { C.memcpy(voidptr(b), voidptr(a), sizeof(a)) }
	println(b)
	unsafe { vmemset(voidptr(b), 0, int(sizeof(b))) }
	println(b)
}
