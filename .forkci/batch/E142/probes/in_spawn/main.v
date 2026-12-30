struct Box {
	v fn (int) int = fn (n int) int {
		f := fn [n] () int {
			return n + 1
		}
		return f()
	}
}

fn run() int {
	b := Box{}
	return b.v(4)
}

fn main() {
	t := spawn run()
	println(t.wait())
}
