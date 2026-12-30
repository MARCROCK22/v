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

fn run[T](o ?T) {
	if o != none && typeof(o).name == 'int' {
		println('yes')
	}
	if o == none || typeof(o).name != 'int' {
		println('no')
	}
}

fn plain(o ?int) {
	if o != none && typeof(o).name == 'int' {
		println('yes')
	}
	if o == none || typeof(o).name != 'int' {
		println('no')
	}
}

fn main() {
	run(?int(3))
	plain(?int(3))
}
