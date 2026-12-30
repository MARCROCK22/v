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
	match v {
		int {
			show(v)
		}
		string {
			show(v)
		}
	}
}

fn plain(v Value) {
	match v {
		int {
			show(v)
		}
		string {
			show(v)
		}
	}
}

fn main() {
	run(Value(3))
	plain(Value(3))
}
