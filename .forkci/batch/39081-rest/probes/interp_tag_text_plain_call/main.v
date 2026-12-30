type Tag = string

fn (t Tag) str() string {
	return '#' + string(t)
}

fn make() Tag {
	return Tag('b')
}

fn main() {
	println('a ${make()} c')
}
