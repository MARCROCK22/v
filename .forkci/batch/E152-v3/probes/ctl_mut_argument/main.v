@[unsafe]
fn copy(mut to voidptr, from voidptr, n int) voidptr {
	unsafe { C.memcpy(to, from, n) }
	return to
}

fn main() {
	mut a := [1, 2]!
	b := [3, 4]!
	mut x := 5
	mut to := voidptr(&a[0])
	r := unsafe { copy(mut to, &b[0], 4) }
	println(a)
	println(r == to)
	unsafe { copy(mut to, &x, 4) }
	x = 6
	println(a)
	println(x)
}
