struct Box[T] {
	list []T
}

fn (b Box[T]) size() int {
	o := ?[]T(b.list)
	if o != none {
		return o.len
	}
	return 0
}

fn main() {
	println(Box[int]{
			list: [1, 2]
		}.size())
}
