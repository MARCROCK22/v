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
	mut names := []string{}
	$for f in Box[[]int].fields {
		names << f.name
	}
	$for f in Box[[3]int].fields {
		names << f.name
	}
	$for f in Pair[[]int, [2]Item].fields {
		names << f.name
	}
	println(names)
}
