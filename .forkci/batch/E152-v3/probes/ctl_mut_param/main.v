fn read(p voidptr) int {
	return unsafe { *(&int(p)) }
}

fn head(mut l [2]int) voidptr {
	l[0]++
	return unsafe { voidptr(l) }
}

fn main() {
	mut l := [1, 2]!
	p := head(mut l)
	l[0] = 3
	println(read(p))
	println(l)
}
