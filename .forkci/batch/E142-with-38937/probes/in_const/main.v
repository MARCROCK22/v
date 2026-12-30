struct Box {
	v fn (int) int = fn (n int) int {
		f := fn [n] () int {
			return n + 1
		}
		return f()
	}
}

const box = Box{}

fn main() {
	println(box.v(4))
}
