fn next(n int) int {
	return n + 1
}

fn num(o ?int) int {
	return o or { -1 }
}

fn main() {
	t := spawn fn (o ?int) int {
		if o == none {
			return -5
		}
		return o + 1
	}(3)
	println(t.wait())
	println(fn (o ?int) int {
			if o == none {
				return -5
			}
			return o + 2
		}(3))
}
