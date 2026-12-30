struct Leaf[T] {
	value T
}

struct Empty {}

type Tree[T] = Empty | Leaf[T]

fn get_or[T](value ?T, tree Tree[T]) T {
	if tree is Leaf[T] {
		return value or { tree.value }
	}
	return value or { panic('empty') }
}

fn main() {
	println(get_or[int](none, Tree[int](Leaf[int]{2})))
}
