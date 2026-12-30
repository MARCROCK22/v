struct Host {}

fn (h Host) kind[U](x U) string {
	return '${U.name} ${x}'
}

fn run[T](x T) {
	h := Host{}
	println([x].map(h.kind(it)))
}

fn main() {
	run('s')
}
