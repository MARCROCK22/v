struct Leaf[T] {
	value T
}

struct Node[T] {
	left T
}

type Tree[T] = Leaf[T] | Node[T]

const tree = Tree[int](Leaf[int]{5})

fn run() {
	if tree is Leaf[int] {
		println(tree.value)
	}
}

fn main() {
	run()
}
