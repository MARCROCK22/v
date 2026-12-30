fn double[T](x T) T {
	return x + x
}

fn half[T](x T) !T {
	if x % 2 == 1 {
		return error('odd')
	}
	return x / 2
}

fn main() {
	a := spawn half[int](8)
	println(a.wait() or { 0 })
	b := spawn half[int](7)
	b.wait() or { println(err) }
}
