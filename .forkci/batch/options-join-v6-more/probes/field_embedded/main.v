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

struct Base {
	n int
}

struct Doc {
	Base
	name string
}

fn run[T](x T, o ?Doc) {
	if o != none {
		println('${show(o.n)} ${show(o.name)}')
	}
	println(show(x))
}

fn main() {
	run(1, ?Doc(Doc{
		Base: Base{5}
		name: 'd'
	}))
}
