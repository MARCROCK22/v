fn kind[U](x U) string {
	return '${U.name} ${x}'
}

fn run_string(x string) {
	r := [[x]].map(kind(it[0]) + it.map(fn (v string) string {
		return kind(v)
	})[0] + kind(it[0]))
	println(r)
}

fn run_f64(x f64) {
	r := [[x]].map(kind(it[0]) + it.map(fn (v f64) string {
		return kind(v)
	})[0] + kind(it[0]))
	println(r)
}

fn main() {
	run_string('s')
	run_f64(2.5)
}
