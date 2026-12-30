fn kind[U](x U) string {
	return '${U.name} ${x}'
}

fn run_string(x string) {
	it := x
	r := [1, 2].map(fn [it] (v int) string {
		return '${v} ' + kind(it)
	})
	println(r)
	println(kind(it))
}

fn run_f64(x f64) {
	it := x
	r := [1, 2].map(fn [it] (v int) string {
		return '${v} ' + kind(it)
	})
	println(r)
	println(kind(it))
}

fn main() {
	run_string('s')
	run_f64(2.5)
}
