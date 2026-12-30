fn opt(n int) ?int {
	if n > 0 {
		return n
	}
	return none
}

fn read() int {
	return later + 1
}

const x = opt(0) or { read() }
const later = opt(0) or { 4 }

fn main() {
	println(x)
}
