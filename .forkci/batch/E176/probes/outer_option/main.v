fn small(n int) ?int {
	if n > 9 {
		return none
	}
	return n
}

fn main() {
	x := small(5)
	if x != none {
		f := fn () string {
			x := 'ab'
			return x + 'c'
		}
		println(f())
		println(x + 1)
	}
}
