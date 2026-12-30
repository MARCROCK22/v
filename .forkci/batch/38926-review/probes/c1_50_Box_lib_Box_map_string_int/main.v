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

// The same loop through a type parameter, which never needed the name of the source.
fn through_parameter[T](_ []T) []string {
	mut fields := []string{}
	$for f in T.fields {
		fields << '${f.name} ${typeof(f.typ).name}'
	}
	return fields
}

fn main() {
	mut fields := []string{}
	$for f in Box[lib.Box[map[string]int]].fields {
		fields << '${f.name} ${typeof(f.typ).name}'
	}
	eprintln(fields)
	expected := through_parameter([]Box[lib.Box[map[string]int]]{})
	eprintln(expected)
	println(fields.len)
	println(fields == expected)
}
