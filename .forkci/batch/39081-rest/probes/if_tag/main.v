type Tag = string

fn (t Tag) str() string {
	return '#' + string(t)
}

fn yes() bool {
	return true
}

fn main() {
	println(if yes() { Tag('b') } else { Tag('c') })
}
