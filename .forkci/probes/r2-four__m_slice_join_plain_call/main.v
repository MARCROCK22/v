fn list() []string {
	return ['a', 'b']
}

fn main() {
	println(list()[0..1].join('-'))
}
