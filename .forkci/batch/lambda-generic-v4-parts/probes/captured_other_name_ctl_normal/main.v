fn kind[U](x U) string {
	return '${U.name} ${x}'
}

fn run(x string) {
	q := 1.5
	r := [x].map(fn [q] (v string) string {
		return kind(q)
	})
	println(r)
}

fn main() {
	run('s')
}
