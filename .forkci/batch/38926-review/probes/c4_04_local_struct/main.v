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
	struct Local {
		a int
	}

	mut fields := []string{}
	$for f in Box[map[string]Local].fields {
		fields << '${f.name} ${typeof(f.typ).name}'
	}
	println(fields == through_parameter([]Box[map[string]Local]{}))
	fields.clear()
	$for f in Box[[2]Local].fields {
		fields << '${f.name} ${typeof(f.typ).name}'
	}
	println(fields == through_parameter([]Box[[2]Local]{}))
	println(fields.len)
	println(Local{}.a)
}
