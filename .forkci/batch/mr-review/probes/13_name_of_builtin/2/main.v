import answers

fn arena_owner() (int, string) {
	return answers.answer(), 'x'
}

fn main() {
	n, s := arena_owner()
	println('${n}${s}')
}
