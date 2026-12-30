fn opt(n int) ?int {
	if n > 0 {
		return n
	}
	return none
}

const x = u64(opt(0) or { 5 })

fn main() {
	println(x)
}
