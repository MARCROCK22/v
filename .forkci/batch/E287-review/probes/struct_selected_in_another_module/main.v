import tags
import user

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
	println(user.first.n)
	h := user.Holder{}
	println('${h.tag.n} ${h.list[0].n}')
	println(user.make('a'))
	println(user.make(Tag{1}.n))
	println(user.read(tags.Named{}))
	println(Named(Tag{1}).name())
}
