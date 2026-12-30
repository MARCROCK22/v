struct Box {
	v fn (int) int = fn (n int) int {
		g := fn (a int) int {
			return a * 10
		}
		f := fn [n, g] () int {
			return g(n)
		}
		return f()
	}
}

fn main() {
	b := Box{}
	println(b.v(4))
}
