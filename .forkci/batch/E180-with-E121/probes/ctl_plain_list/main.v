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

fn run[T](o []T, p ?T) {
	if p != none {
		show(o[0])
		show(o[..1])
		show(p)
	}
}

fn main() {
	run([1, 2], ?int(3))
}
