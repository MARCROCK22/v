import lib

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
	mut found := []string{}
	$for f in Box[map[string]lib.Thing].fields {
		$if f.typ is map[string]lib.Thing {
			found << f.name
		} $else $if f.typ is int {
			found << 'int'
		} $else {
			found << 'other ${f.name}'
		}
	}
	println(found)
}
