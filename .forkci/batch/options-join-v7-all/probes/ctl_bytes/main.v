fn num(v voidptr) string {
	return '${u64(v)}'
}

struct Item {
	x int
	n int
}

struct Box {
mut:
	p voidptr
}

fn fill(mut dest voidptr, value u8, len int) voidptr {
	mut d := unsafe { &u8(dest) }
	for i in 0 .. len {
		unsafe {
			d[i] = value
		}
	}
	return dest
}

fn main() {
	mut list := [u8(1), 2, 3]
	mut p := list.data
	r := fill(mut p, 9, 2)
	println(list)
	println(r == p)
}
