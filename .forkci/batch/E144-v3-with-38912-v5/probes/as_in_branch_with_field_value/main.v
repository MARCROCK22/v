interface Any {}

struct Num {
	value int
}

struct Word {
	value string
}

fn text(a ?Any) string {
	if a != none {
		if a is Num {
			return 'num ${(a as Num).value}'
		}
		if a is Word {
			return 'word ${(a as Word).value}'
		}
	}
	return 'none'
}

fn main() {
	println(text(Any(Num{7})))
	println(text(Any(Word{'abc'})))
}
