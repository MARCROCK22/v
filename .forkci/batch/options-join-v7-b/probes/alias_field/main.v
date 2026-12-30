fn show[T](x T) {
	println('${T.name}: ${x}')
}

fn same[T](a T, b T) string {
	return T.name
}

fn count[T](x T, list []T) string {
	return '${T.name} ${list.len}'
}

fn id[T](x T) T {
	return x
}

struct Holder {
mut:
	o ?int
	all []?int
}

type Id = int

struct Row {
	id ?Id
}

fn run(r Row) {
	if r.id != none {
		show(r.id)
	}
}

fn main() {
	run(Row{
		id: Id(3)
	})
}
