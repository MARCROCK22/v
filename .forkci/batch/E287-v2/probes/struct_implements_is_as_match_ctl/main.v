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

fn kind(n Named) string {
	return match n {
		tags.Label { 'struct of tags ${n.n}' }
		Tag { 'tag ${n.n}' }
		else { 'none' }
	}
}

fn main() {
	for n in [Named(tags.Label{ n: 3 }), Named(Tag{1})] {
		println('${n.name()} ${n is tags.Label} ${n is Tag} ${kind(n)}')
		if n is tags.Label {
			println(n.n + 1)
		}
	}
	first := Named(tags.Label{ n: 7 })
	back := first as tags.Label
	println(back.n)
}
