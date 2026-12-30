import tags

interface Named {
	name() string
}

struct Tag {
	n int
}

fn (t Tag) name() string {
	return 'tag ${t.n}'
}

struct Item {
	tag   Named
	n     int = 3
	inner tags.Label
}

fn main() {
	items := map[string]Item{}
	println(items['none'].n)
	println(items['none'].inner.n)
}
