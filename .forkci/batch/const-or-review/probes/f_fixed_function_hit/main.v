fn pair(ok bool) ?[2]int {
	if ok {
		return [1, 2]!
	}
	return none
}

fn main() {
	x := pair(true) or { [3, 4]! }
	println(x)
}
