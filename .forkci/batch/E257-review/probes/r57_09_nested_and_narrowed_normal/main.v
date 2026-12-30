struct Leaf[T] {
mut:
	value T
}

struct Fork[T] {
mut:
	left  Leaf[T]
	right []Leaf[T]
	next  ?Leaf[T]
}

type Node[T] = Fork[T] | Leaf[T]

fn f(value int) {
	mut fork := Fork[int]{
		right: [Leaf[int]{}]
	}
	fork.left.value = value
	fork.right[0].value = value
	fork.next = Leaf[int]{}
	println(fork.left.value)
	println(fork.right[0].value)
	mut node := Node[int](Leaf[int]{})
	if mut node is Leaf[int] {
		node.value = value
		println(node.value)
	}
}

fn main() {
	f(1)
}
