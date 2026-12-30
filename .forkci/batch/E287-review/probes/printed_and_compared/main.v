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
	tag Named
}

fn main() {
	a := Item{
		tag: Tag{1}
	}
	b := Item{
		tag: Tag{1}
	}
	c := Item{
		tag: Tag{2}
	}
	println('${a == b} ${a == c} ${[a] == [b]} ${[a.tag] == [c.tag]}')
	println(a)
	println(a.tag)
	println(tags.Named{} == tags.Named{ n: 4 })
}
