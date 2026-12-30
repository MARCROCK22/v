struct Box {
	v fn (int) int = fn (n int) int {
		f := fn [n] () int {
			return n + 1
		}
		return f()
	}
}

fn first() int {
	return Box{}.v(1)
}

fn second() int {
	return Box{}.v(2)
}

fn main() {
	b := Box{}
	c := Box{}
	println(b.v(4) + c.v(5) + first() + second())
}
