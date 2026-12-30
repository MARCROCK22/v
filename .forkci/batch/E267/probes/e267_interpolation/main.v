struct Unit {
	n int
}

fn (u Unit) str() string {
	return 'u${u.n}'
}

const one = Unit{1}

struct Item {
	text string = '<${one}>'
}

fn main() {
	items := map[string]Item{}
	println(items['a'].text)
}
