struct Box {
	v fn (int) int = fn (n int) int {
		f := fn [n] () int {
			return n + 1
		}
		return f()
	}
}

fn test_box() {
	b := Box{}
	assert b.v(4) == 5
	println(b.v(4))
}
