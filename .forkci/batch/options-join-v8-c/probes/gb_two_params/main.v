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

fn pair[A, B](a A, b B) string {
	return '${A.name} ${B.name}'
}

fn run[T](o ?T, p ?string) {
	if o != none && p != none {
		println(pair(o, p))
		println(same(o, o))
	}
}

fn plain(o ?int, p ?string) {
	if o != none && p != none {
		println(pair(o, p))
		println(same(o, o))
	}
}

fn main() {
	run(?int(3), ?string('a'))
	plain(?int(3), ?string('a'))
}
