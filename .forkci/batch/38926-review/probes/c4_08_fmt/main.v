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

fn show[T]() {
	$for f in T.fields {
		println(f.name)
	}
}

fn main() {
	$for x in ['a', 'b'] {
		println(x)
	}
	$for x in (Item).fields {
		println(x)
	}
	$for x in 0 .. 3 {
		println(x)
	}
	$for x in Box[map[string]int].fields {
		println(x)
	}
	$for x in Box[[3]int].fields {
		println(x)
	}
	$for x in Box[[size]int].fields {
		println(x)
	}
	$for x in Box[[]int].fields {
		println(x)
	}
	$for x in Box[?int].fields {
		println(x)
	}
	$for x in Box[&Item].fields {
		println(x)
	}
	$for x in Box[fn (int) int].fields {
		println(x)
	}
	$for x in Box[chan int].fields {
		println(x)
	}
	$for x in Box[Box[map[string]int]].fields {
		println(x)
	}
	$for x in Pair[int, map[string][]int].methods {
		println(x)
	}
	$for x in 'a b'.split(' ') {
		println(x)
	}
	show[Box[map[string]int]]()
	show[Box[[3]int]]()
	a := Box[map[string]int]{}
	b := Box[[3]int]{}
	println(a)
	println(b)
}
