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

fn run[T](o ?[]T) {
	if o != none {
		x := id(o[0])
		show(x)
		show(id(o[1]))
	}
}

fn main() {
	run(?[]int([1, 2]))
}
