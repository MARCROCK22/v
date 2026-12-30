struct Box[T] {
	v T
}

fn (b Box[T]) get() T {
	return b.v
}

fn (b Box[T]) same[U](x U) U {
	return x
}

fn main() {
	b := Box[[]int]{[1, 2]}
	println(b.get()[7] or { -1 })
	println(b.same(['a'])[7] or { 'none' })
	println(b.same(['a'])[0] or { 'none' })
}
