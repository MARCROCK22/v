fn kind[U](x U) string {
	return '${U.name} ${x}'
}

fn run(x string) {
	it := 1.5
	r := [x].map(fn [it] (v string) string {
		return kind(it)
	})
	println(r)
	println(kind(it))
}

fn main() {
	run('s')
}
