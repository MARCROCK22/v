fn flag(name string) ?bool {
	println(name)
	return none
}

fn main() {
	x := (flag('a') or { false }) && (flag('b') or { true })
	println(x)
}
