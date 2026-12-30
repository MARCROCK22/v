struct Box {
	v fn (int) int = fn (n int) int {
		f := fn [n] () int {
			return n + 1
		}
		return f()
	}
}

fn main() {
	g := fn () int {
		return 1
	}
	b := Box{}
	println(b.v(4) + g())
}
