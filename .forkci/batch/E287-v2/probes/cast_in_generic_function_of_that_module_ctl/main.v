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

fn main() {
	println(tags.convert[Tag, Named](Tag{1}).name())
	println(tags.convert[tags.Label, Named](tags.Label{}).name())
}
