interface Any {}

struct Num {
	value int
}

struct Word {
	value string
}

fn num(a ?Any) int {
	if a != none {
		n := a as Num
		return n.value
	}
	return -1
}

fn word(a ?Any) string {
	return if a != none { (a as Word).value } else { 'none' }
}

fn main() {
	println(num(Any(Num{7})))
	println(word(Any(Word{'abc'})))
}
