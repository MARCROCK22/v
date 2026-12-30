interface Valued {
	value int
}

struct Num {
	value int
}

struct Pair {
	value int
	other int
}

fn text(a ?Valued) string {
	if a != none {
		if a is Num {
			return 'num ${a.value}'
		}
		p := a as Pair
		return 'pair ${p.value} ${p.other} ${a.value}'
	}
	return 'none'
}

fn main() {
	println(text(Valued(Num{7})))
	println(text(Valued(Pair{1, 2})))
}
