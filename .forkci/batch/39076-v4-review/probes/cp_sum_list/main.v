fn both[T](x T, l []T) string {
	_ = x
	return '${T.name} ${l.len}'
}

type Value = int | string

fn run[T](a T, l []T) {
	if a is int {
		println(both(a, l))
	}
}

fn main() {
	run(Value(3), [Value(3), Value('a')])
}
