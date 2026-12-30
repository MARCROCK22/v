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

fn main() {
	$for m in Box[map[string]int].methods {
		println('${m.name} ${m.return_type == typeof[int]().idx}')
	}
	$for m in Box[[3]int].methods {
		println('${m.name} ${m.return_type == typeof[int]().idx}')
	}
}
