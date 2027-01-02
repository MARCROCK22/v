import ids

type Tag = string

fn (t Tag) str() string {
	return 'Tag ' + string(t)
}

fn main() {
	ids.show()
	println(ids.same(ids.Id(2)))
	println(ids.same(Tag('a')))
}
