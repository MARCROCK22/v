fn flag(name string) ?bool {
	println(name)
	return none
}

const x = (flag('a') or { true }) || (flag('b') or { true })

fn main() {
	println(x)
}
