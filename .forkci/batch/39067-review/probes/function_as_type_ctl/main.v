fn neg(a int) int {
	return -a
}

struct FnHolder[T] {
	func T
}

fn (h FnHolder[T]) call(a int) int {
	return h.func(a)
}

fn hold[T](func T, a int) int {
	h := FnHolder{func}
	return h.call(a)
}

fn main() {
	println(hold(neg, 3))
}
