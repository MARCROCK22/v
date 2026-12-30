fn first(l [2]int) int {
	return unsafe { (&int(l))[0] }
}

fn second(l [2]int) int {
	p := unsafe { voidptr(l) }
	return unsafe { (&int(p))[1] }
}

fn main() {
	l := [1, 2]!
	println(first(l))
	println(second(l))
}
