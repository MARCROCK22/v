import answers
import lib

struct Mine {
	n int
}

fn main() {
	b, n := lib.pair(Mine{7})
	println(b.value.n + n + answers.answer())
}
