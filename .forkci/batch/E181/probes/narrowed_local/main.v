type Value = int | string

fn kind[U](x U) string {
	return '${U.name} ${x}'
}

fn run[T](x T, s Value) {
	if s is string {
		v := s
		println(kind(v))
	}
	println(x)
}

fn main() {
	run(1, 'ab')
}
