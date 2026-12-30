import other

struct Box[T] {
	v T
}

fn (b Box[T]) str() string {
	return 'main ${b.v}'
}

fn (a Box[T]) + (b Box[T]) Box[T] {
	return Box[T]{a.v + b.v}
}

fn main() {
	println(Box[int]{4}.v)
	println((other.twin_box() + other.twin_box()).v)
}
