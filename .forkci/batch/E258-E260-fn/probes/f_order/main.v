fn step(name string, ok bool) ?int {
	println(name)
	if ok {
		return 1
	}
	return none
}

fn main() {
	x := (step('a', true) or { 10 }) + (step('b', false) or { 20 }) + (step('c', true) or { 30 })
	println(x)
}
