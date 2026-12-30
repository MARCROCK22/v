struct Box[T] {
	name T
}

struct Outer[T] {
	inner Box[T]
}

fn main() {
	println(Outer[int]{}.inner.name + 1)
	println(Outer[string]{}.inner.name + 'x')
}
