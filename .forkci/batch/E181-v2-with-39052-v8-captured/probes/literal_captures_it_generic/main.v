fn kind[U](x U) string {
	return '${U.name} ${x}'
}

fn run[T](x T) {
	it := x
	r := [1, 2].map(fn [it] (v int) string {
		return '${v} ' + kind(it)
	})
	println(r)
	println(kind(it))
}

fn main() {
	run('s')
	run(2.5)
}
