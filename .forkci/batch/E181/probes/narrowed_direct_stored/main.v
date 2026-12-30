type Value = int | string

fn kind[U](x U) string {
	return '${U.name} ${x}'
}

fn run[T](x T, s Value) {
	if s is string {
		k := kind(s)
		println(k)
	}
	println(x)
}

fn main() {
	run(1, 'ab')
}
