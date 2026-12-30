struct Text {
mut:
	s string
}

struct Holder {
	text Text
}

fn (a Holder) == (b Holder) bool {
	mut x := Text{a.text.s}
	x.s += '!'
	mut list := [b.text.s]
	list[0] += '!'
	return x.s == list[0]
}

fn main() {
	println(Holder{Text{'a'}} in [Holder{Text{'a'}}])
}
