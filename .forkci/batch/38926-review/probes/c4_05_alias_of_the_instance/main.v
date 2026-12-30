struct Item {
	x int
}

struct Box[T] {
	value T
	n     int
}

fn (b Box[T]) count() int {
	return b.n
}

struct Pair[A, B] {
	first  A
	second B
}

type Dict = map[string]int

const size = 3

type Table = Box[map[string]int]
type Triple = Box[[3]int]

fn main() {
	$for f in Table.fields {
		println('${f.name} ${typeof(f.typ).name}')
	}
	$for f in Triple.fields {
		println('${f.name} ${typeof(f.typ).name}')
	}
}
