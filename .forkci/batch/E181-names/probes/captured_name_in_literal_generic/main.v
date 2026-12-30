fn kind[U](x U) string {
	return '${U.name} ${x}'
}

fn run[T](x T) {
	it := 1.5
	r := [x].map(fn [it] (v T) string {
		return kind(it)
	})
	println(r)
	println(kind(it))
}

fn main() {
	run('s')
}
