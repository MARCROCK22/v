fn pair(ok bool) ?[2]int {
	if ok {
		return [1, 2]!
	}
	return none
}

const x = pair(false) or { [3, 4]! }

fn main() {
	println(x)
}
