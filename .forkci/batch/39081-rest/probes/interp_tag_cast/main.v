type Tag = string

fn (t Tag) str() string {
	return '#' + string(t)
}

fn main() {
	println('${Tag('b')}')
}
