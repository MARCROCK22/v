struct Leaf[T] {
	item T
}

struct Empty {}

type Tree[T] = Empty | Leaf[T]

fn (t Tree[T]) label[U](u U) string {
	return match t {
		Leaf[T] { 'leaf ${t.item}:${u}' }
		Empty { 'empty:${u}' }
	}
}

fn main() {
	t := Tree[int](Leaf[int]{
		item: 3
	})
	f := t.label[string]
	println(f('x'))
}
