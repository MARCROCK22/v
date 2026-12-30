fn kind[U](x U) string {
	return '${U.name} ${x}'
}

fn run[T](x T) {
	for _ in 0 .. 1 {
		it := true
		println(kind(it))
	}
	it := x
	r := [1].map(fn [it] (v int) string {
		return '${v} ' + kind(it)
	})
	println(r)
}

fn main() {
	run('s')
	run(2.5)
}
