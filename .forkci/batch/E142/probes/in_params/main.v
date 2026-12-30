@[params]
struct Box {
	v fn (int) int = fn (n int) int {
		f := fn [n] () int {
			return n + 1
		}
		return f()
	}
}

fn run(b Box) int {
	return b.v(4)
}

fn main() {
	println(run())
}
