type Words = []string

fn (w Words) map(text string) string {
	return 'own ${text}'
}

fn kind[U](x U) string {
	return '${U.name} ${x}'
}

fn run[T](x T) {
	it := x
	words := Words(['q'])
	println(words.map(kind(it)))
}

fn main() {
	run('s')
	run(2.5)
}
