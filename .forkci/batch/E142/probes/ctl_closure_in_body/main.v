struct Box {
	v fn (int) int = fn (n int) int {
		f := fn [n] () int {
			return n + 1
		}
		return f()
	}
}

fn main() {
	n := 4
	b := Box{ v: fn [n] (k int) int {
		return n * k
	} }
	println(b.v(3))
}
