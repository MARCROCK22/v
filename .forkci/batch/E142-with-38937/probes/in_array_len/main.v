struct Box {
	v fn (int) int = fn (n int) int {
		f := fn [n] () int {
			return n + 1
		}
		return f()
	}
}

fn main() {
	b := []Box{len: 2}
	println(b[0].v(4))
	println(b[1].v(5))
}
