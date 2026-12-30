fn kind[U](x U) string {
	return '${U.name} ${x}'
}

fn run[T](x T) {
	it := x
	r := [7, 3].filter(fn [it] (v int) bool {
		return kind(it).len > v
	})
	println(r)
}

fn main() {
	run('s')
	run(2.5)
}
