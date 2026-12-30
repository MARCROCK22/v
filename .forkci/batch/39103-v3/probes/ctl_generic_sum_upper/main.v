@[generated]
module main

struct Thing {
	n int
}

struct Empty {}

struct Node[T] {
	v T
}

type Tree[T] = Empty | Node[T]

interface Getter[T] {
	get() T
}

struct Store {
	t Thing
}

fn (s Store) get() Thing {
	return s.t
}

fn count(t Tree[Thing]) int {
	return match t {
		Empty { 0 }
		Node[Thing] { t.v.n }
	}
}

fn read(g Getter[Thing]) int {
	return g.get().n
}

fn main() {
	println(count(Node[Thing]{Thing{5}}))
	println(count(Tree[Thing](Empty{})))
	println(read(Store{Thing{6}}))
}
