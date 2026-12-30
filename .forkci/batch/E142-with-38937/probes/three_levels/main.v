struct Box {
	v fn (int) int = fn (n int) int {
		f := fn [n] () int {
			k := n * 2
			g := fn [n, k] () int {
				return n + k
			}
			return g() + 1
		}
		return f()
	}
}

fn main() {
	b := Box{}
	println(b.v(4))
}
