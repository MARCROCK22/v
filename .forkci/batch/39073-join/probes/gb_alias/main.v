fn show[T](x T) {
	println('${T.name}: ${x}')
}

fn kind[T](x T) string {
	return T.name
}

fn id[T](x T) T {
	return x
}

fn same[T](a T, b T) string {
	return T.name
}

fn opt[T](x ?T) string {
	return T.name
}

fn first[T](a []T) string {
	return T.name
}

fn count[T](all ...T) string {
	return '${T.name} ${all.len}'
}

type Id = int

fn run[T](o ?T) {
	if o != none {
		println(kind(o))
	}
	if o == none {
		return
	}
	println(kind(o))
}

fn plain(o ?Id) {
	if o != none {
		println(kind(o))
	}
	if o == none {
		return
	}
	println(kind(o))
}

fn main() {
	run(?Id(Id(3)))
	plain(?Id(Id(3)))
}
