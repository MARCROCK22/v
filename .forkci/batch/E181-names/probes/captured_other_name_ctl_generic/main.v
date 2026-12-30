fn kind[U](x U) string {
	return '${U.name} ${x}'
}

fn run[T](x T) {
	q := 1.5
	r := [x].map(fn [q] (v T) string {
		return kind(q)
	})
	println(r)
}

fn main() {
	run('s')
}
