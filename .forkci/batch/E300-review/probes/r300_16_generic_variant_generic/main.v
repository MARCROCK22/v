struct Empty {}

struct Node[T] {
	value T
	count int
}

type Tree[T] = Empty | Node[T]

fn f[T](_ T, tree Tree[T]) {
	if tree is Node[T] {
		$for field in tree.fields {
			println(field.name)
		}
	}
	println('end')
}

fn main() {
	f(1, Tree[int](Node[int]{ value: 1 }))
}
