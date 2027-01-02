type Tag = string

fn (t Tag) str() string {
	return '#' + string(t)
}

fn main() {
	p := &[]Tag(unsafe { nil })
	println('${p}')
	println(p.str())
}
