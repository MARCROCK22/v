module main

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
	println('${Tag{1}.name()} ${count_of_struct()}')
}
