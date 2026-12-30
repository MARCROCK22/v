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

type Value = int | string

fn run[T](v T) {
	if v is int && kind(v) == 'int' {
		println('yes')
	}
	if v !is int || kind(v) != 'int' {
		println('no')
	}
}

fn plain(v Value) {
	if v is int && kind(v) == 'int' {
		println('yes')
	}
	if v !is int || kind(v) != 'int' {
		println('no')
	}
}

fn main() {
	run(Value(3))
	plain(Value(3))
}
