fn kind[T](x T) string {
	_ = x
	return T.name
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
