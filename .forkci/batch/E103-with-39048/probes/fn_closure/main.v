import m

fn main() {
	first := 99
	f := fn [first] () int {
		return m.draw() + first
	}
	println(f())
}
