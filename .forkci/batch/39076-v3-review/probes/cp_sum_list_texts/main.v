fn has[T](x T, l []T) string {
	mut s := ''
	for v in l {
		s += if v == x { 'y' } else { 'n' }
	}
	return s
}

type Value = int | string

fn run[T](a T, l []T) {
	if a is int {
		println(has(a, l))
	}
}

fn main() {
	run(Value(3), [Value(3), Value('a'), Value(4)])
}
