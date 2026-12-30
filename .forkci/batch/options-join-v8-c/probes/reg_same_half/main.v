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

fn run[T](a ?T, b ?T) {
	if a != none {
		println(same(a, b))
		println(same(b, a))
		println(count(a, b))
	}
}

fn main() {
	run(?int(3), ?int(4))
}
