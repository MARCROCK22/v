fn list() []string {
	return ['a', 'b']
}

fn main() {
	x := list()[7] or { 'none' }
	println(x)
	println(list()[0..1].join('-'))
	println(list().clone().last())
}
