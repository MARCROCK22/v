struct Box {
	v fn (int) int = fn (n int) int {
		f := fn [n] () int {
			return n + 1
		}
		return f()
	}
}

struct Outer {
	box Box
}

fn main() {
	o := Outer{}
	println(o.box.v(4))
}
