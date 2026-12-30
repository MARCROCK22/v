fn opt(n int) ?int {
	if n > 0 {
		return n
	}
	return none
}

const x = {
	'a': opt(0) or { 5 }
	'b': opt(2) or { 6 }
}

fn main() {
	println(x)
}
