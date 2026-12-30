import other

struct Box[T] {
	v T
}

fn (b Box[T]) str() string {
	return 'main ${b.v}'
}

fn (b Box[T]) twice() T {
	return b.v + b.v
}

fn main() {
	println(Box[int]{4}.twice())
	println(other.box().twice())
}
