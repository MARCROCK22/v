struct Unit {
	n int
}

fn (u Unit) label() string {
	return 'unit ${u.n}'
}

const one = Unit{1}

struct Item {
	text string = one.label()
}

fn main() {
	items := map[string]Item{}
	println(items['a'].text)
}
