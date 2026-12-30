struct Box {
	v fn (int) fn () int = fn (n int) fn () int {
		return fn [n] () int {
			return n + 1
		}
	}
}

fn main() {
	b := Box{}
	f := b.v(4)
	println(f())
	println(f())
}
