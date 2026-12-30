fn kind[U](x U) string {
	return '${U.name} ${x}'
}

fn run_string(x string) {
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

fn run_f64(x f64) {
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
	run_string('s')
	run_f64(2.5)
}
