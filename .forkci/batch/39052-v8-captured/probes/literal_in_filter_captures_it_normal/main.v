fn kind[U](x U) string {
	return '${U.name} ${x}'
}

fn run_string(x string) {
	it := x
	r := [7, 3].filter(fn [it] (v int) bool {
		return kind(it).len > v
	})
	println(r)
}

fn run_f64(x f64) {
	it := x
	r := [7, 3].filter(fn [it] (v int) bool {
		return kind(it).len > v
	})
	println(r)
}

fn main() {
	run_string('s')
	run_f64(2.5)
}
