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

// The same loop through a type parameter, which never needed the name of the source.
fn through_parameter[T](_ []T) []string {
	mut fields := []string{}
	$for f in T.fields {
		fields << '${f.name} ${typeof(f.typ).name}'
	}
	return fields
}

fn direct[T]() []string {
	mut fields := []string{}
	$for f in Box[Box[map[string]T]].fields {
		fields << '${f.name} ${typeof(f.typ).name}'
	}
	eprintln(fields)
	return fields
}

fn expected[T]() []string {
	return through_parameter([]Box[Box[map[string]T]]{})
}

fn main() {
	println(direct[int]().len)
	println(direct[int]() == expected[int]())
	println(direct[string]() == expected[string]())
	println(direct[Item]() == expected[Item]())
}
