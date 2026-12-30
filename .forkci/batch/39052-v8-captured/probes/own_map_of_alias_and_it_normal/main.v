type Words = []string

fn (w Words) map(text string) string {
	return 'own ${text}'
}

fn kind[U](x U) string {
	return '${U.name} ${x}'
}

fn run_string(x string) {
	it := x
	words := Words(['q'])
	println(words.map(kind(it)))
}

fn run_f64(x f64) {
	it := x
	words := Words(['q'])
	println(words.map(kind(it)))
}

fn main() {
	run_string('s')
	run_f64(2.5)
}
