struct Box {
	v fn (?int) int = fn (n ?int) int {
		f := fn [n] () int {
			return n or { 9 }
		}
		return f()
	}
}

fn main() {
	b := Box{}
	println(b.v(none))
	println(b.v(4))
}
