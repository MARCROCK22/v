type Texts = []string

fn kind[U](x U) string {
	return '${U.name} ${x}'
}

fn run[T](x T, texts Texts) {
	println(texts.map(kind(it)))
	println(x)
}

fn main() {
	run(1, Texts(['q']))
}
