fn opt(n int) ?int {
	if n > 0 {
		return n
	}
	return none
}

fn main() {
	x := fn (count int) int {
		mut n := 0
		for i in 0 .. count {
			n += opt(i) or { 10 }
		}
		return n
	}
	println(x(4))
}
