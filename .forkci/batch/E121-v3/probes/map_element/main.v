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

fn run[T](o ?map[string]T) {
	if o != none {
		show(o['a'])
	}
}

fn main() {
	run(?map[string]int({
		'a': 1
	}))
}
