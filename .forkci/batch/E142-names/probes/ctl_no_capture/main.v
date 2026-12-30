struct Box {
	v fn (int) int = fn (n int) int {
		f := fn (n int) int {
			return n + 1
		}
		return f(n)
	}
}

fn main() {
	b := Box{}
	println(b.v(4))
}
