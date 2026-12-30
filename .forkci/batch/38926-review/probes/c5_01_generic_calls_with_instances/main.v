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

fn fields_of[T]() []string {
	mut fields := []string{}
	$for f in T.fields {
		fields << '${f.name} ${typeof(f.typ).name}'
	}
	return fields
}

fn main() {
	println(fields_of[Box[map[string]int]]())
	println(fields_of[Box[[3]int]]())
	println(fields_of[Box[[]int]]())
	println(fields_of[Pair[map[string]int, [2]Item]]().len)
	println(typeof[Box[map[string]int]]().name.all_after_last('.'))
	println(typeof[Box[[3]int]]().name.all_after_last('.'))
	println(sizeof(Box[[3]int]))
}
