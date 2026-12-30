fn flag(name string) ?bool {
	println(name)
	return none
}

const x = (flag('a') or { false }) && (flag('b') or { true })

fn main() {
	println(x)
}
