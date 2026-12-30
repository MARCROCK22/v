fn opt(n int) ?int {
	if n > 0 {
		return n
	}
	return none
}

const x = '${opt(0) or { 5 }}-${opt(2) or { 6 }}'

fn main() {
	println(x)
}
