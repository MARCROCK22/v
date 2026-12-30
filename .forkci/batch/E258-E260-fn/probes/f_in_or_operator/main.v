fn flag(name string) ?bool {
	println(name)
	return none
}

fn main() {
	x := (flag('a') or { true }) || (flag('b') or { true })
	println(x)
}
