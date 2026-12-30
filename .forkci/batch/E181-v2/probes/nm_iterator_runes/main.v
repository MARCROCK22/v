fn kind[U](x U) string {
	return '${U.name} ${x}'
}

fn run[T](x T) {
	for r in 'ab'.runes_iterator() {
		println(kind(r))
	}
	println(x)
}

fn main() {
	run('s')
}
