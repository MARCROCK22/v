fn kind[T](x T) string {
	return T.name
}

fn show[T](x T) string {
	return '${T.name}: ${x}'
}

fn same[T](a T, b T) string {
	return T.name
}

fn count[T](x T, list []T) string {
	return '${T.name} ${list.len}'
}

fn turned[T](list []T, x T) string {
	return '${T.name} ${list.len}'
}

type Id = int

struct Row {
	id  ?Id
	all []?Id
	by  map[string]?Id
}

struct Table {
	row Row
}

fn run(h Table) {
	x := h.row.id
	if x != none {
		println(kind(x))
	}
}

fn main() {
	run(Table{Row{
		id:  Id(3)
		all: [?Id(Id(4)), none]
		by:  {
			'a': ?Id(Id(5))
		}
	}})
}
