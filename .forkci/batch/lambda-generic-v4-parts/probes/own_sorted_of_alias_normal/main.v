type Words = []string

fn (w Words) map(text string) string {
	return 'own ${text}'
}

fn (w Words) sorted(text string) string {
	return 'own ${text}'
}

fn kind[U](x U) string {
	return '${U.name} ${x}'
}

fn run(x string) {
	a := 1.5
	words := Words(['q'])
	println(words.sorted(kind(a)))
	println(x)
}

fn main() {
	run('s')
}
