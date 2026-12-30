import answers
import lib

fn main() {
	b, n := lib.Box[string]{'s'}.split()
	println('${b.value}${n}${answers.answer()}')
}
