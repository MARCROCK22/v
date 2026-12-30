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

fn (i Id) str() string {
	return 'id ${int(i)}'
}

fn run(h Row) {
	if h.id != none {
		println(show(h.id))
	}
}

fn main() {
	run(Row{
		id:  Id(3)
		all: [?Id(Id(4)), none]
		by:  {
			'a': ?Id(Id(5))
		}
	})
}
