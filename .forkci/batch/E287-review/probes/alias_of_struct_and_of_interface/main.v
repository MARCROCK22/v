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

type Label2 = Named

fn main() {
	println('${tags.Other{}.n} ${tags.Other{ n: 2 }.n}')
	l := Label2(Tag{3})
	println(l.name())
}
