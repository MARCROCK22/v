interface Showable {
	str() string
}

struct Tag {
	name string
}

fn (t Tag) str() string {
	return 'tag:${t.name}'
}

fn make_ifaces() [2]Showable {
	return [Showable(Tag{
		name: 'x'
	}), Showable(Tag{
		name: 'y'
	})]!
}

const ifaces = make_ifaces()

fn main() {
	println('${ifaces}')
	println(ifaces.str())
}
