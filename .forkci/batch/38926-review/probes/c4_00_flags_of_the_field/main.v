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

fn through_parameter[T](_ []T) []string {
	mut fields := []string{}
	$for f in T.fields {
		fields << '${f.name} ${f.is_map} ${f.is_array} ${f.is_struct} ${f.is_option} ${f.is_chan} ${f.indirections}'
	}
	return fields
}

fn main() {
	mut fields := []string{}
	$for f in Box[map[string]int].fields {
		fields << '${f.name} ${f.is_map} ${f.is_array} ${f.is_struct} ${f.is_option} ${f.is_chan} ${f.indirections}'
	}
	eprintln(fields)
	println(fields == through_parameter([]Box[map[string]int]{}))
	fields.clear()
	$for f in Box[[]int].fields {
		fields << '${f.name} ${f.is_map} ${f.is_array} ${f.is_struct} ${f.is_option} ${f.is_chan} ${f.indirections}'
	}
	eprintln(fields)
	println(fields == through_parameter([]Box[[]int]{}))
	fields.clear()
	$for f in Box[[3]int].fields {
		fields << '${f.name} ${f.is_map} ${f.is_array} ${f.is_struct} ${f.is_option} ${f.is_chan} ${f.indirections}'
	}
	eprintln(fields)
	println(fields == through_parameter([]Box[[3]int]{}))
	fields.clear()
	$for f in Box[&Item].fields {
		fields << '${f.name} ${f.is_map} ${f.is_array} ${f.is_struct} ${f.is_option} ${f.is_chan} ${f.indirections}'
	}
	eprintln(fields)
	println(fields == through_parameter([]Box[&Item]{}))
	fields.clear()
	$for f in Box[?int].fields {
		fields << '${f.name} ${f.is_map} ${f.is_array} ${f.is_struct} ${f.is_option} ${f.is_chan} ${f.indirections}'
	}
	eprintln(fields)
	println(fields == through_parameter([]Box[?int]{}))
	fields.clear()
	$for f in Box[chan int].fields {
		fields << '${f.name} ${f.is_map} ${f.is_array} ${f.is_struct} ${f.is_option} ${f.is_chan} ${f.indirections}'
	}
	eprintln(fields)
	println(fields == through_parameter([]Box[chan int]{}))
	fields.clear()
}
