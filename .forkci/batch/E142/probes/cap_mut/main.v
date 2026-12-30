struct Box {
	v fn (int) int = fn (n int) int {
		mut total := n
		add := fn [mut total] () int {
			total++
			return total
		}
		add()
		return add()
	}
}

fn main() {
	b := Box{}
	println(b.v(4))
}
