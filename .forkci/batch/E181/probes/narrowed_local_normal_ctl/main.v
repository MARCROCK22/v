type Value = int | string

fn kind[U](x U) string {
	return '${U.name} ${x}'
}

fn run(s Value) {
	if s is string {
		v := s
		println(kind(v))
	}
}

fn main() {
	run('ab')
}
