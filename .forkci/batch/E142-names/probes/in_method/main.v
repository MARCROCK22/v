struct Box {
	v fn (int) int = fn (n int) int {
		f := fn [n] () int {
			return n + 1
		}
		return f()
	}
}

struct Maker {}

fn (m Maker) make() Box {
	return Box{}
}

fn main() {
	println(Maker{}.make().v(4))
}
