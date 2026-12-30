fn opt(n int) ?int {
	if n > 0 {
		return n
	}
	return none
}

const x = opt(later) or { 7 }
const later = opt(0) or { 4 }

fn main() {
	println(x)
	println(later)
}
