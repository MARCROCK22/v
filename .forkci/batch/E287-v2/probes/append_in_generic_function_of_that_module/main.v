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
	println(tags.collect[Tag, Named](Tag{1})[0].name())
}
