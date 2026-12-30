import answers
import lib

fn both() (int, string) {
	return answers.answer(), 'x'
}

fn main() {
	n, s := both()
	println('${n}${s}${lib.used()}')
}
