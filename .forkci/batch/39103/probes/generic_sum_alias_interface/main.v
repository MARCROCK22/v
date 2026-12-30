@[generated]
module main

struct thing {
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
	t thing
}

fn (s Store) get() thing {
	return s.t
}

fn count(t Tree[thing]) int {
	return match t {
		Empty { 0 }
		Node[thing] { t.v.n }
	}
}

fn read(g Getter[thing]) int {
	return g.get().n
}

fn main() {
	println(count(Node[thing]{thing{5}}))
	println(count(Tree[thing](Empty{})))
	println(read(Store{thing{6}}))
}
