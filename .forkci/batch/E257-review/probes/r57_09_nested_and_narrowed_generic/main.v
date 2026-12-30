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

fn f[T](value T) {
	mut fork := Fork[T]{
		right: [Leaf[T]{}]
	}
	fork.left.value = value
	fork.right[0].value = value
	fork.next = Leaf[T]{}
	println(fork.left.value)
	println(fork.right[0].value)
	mut node := Node[T](Leaf[T]{})
	if mut node is Leaf[T] {
		node.value = value
		println(node.value)
	}
}

fn main() {
	f(1)
}
