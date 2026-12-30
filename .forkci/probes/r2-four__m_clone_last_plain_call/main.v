fn list() []string {
	return ['a', 'b']
}

fn main() {
	println(list().clone().last())
}
