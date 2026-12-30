struct Box {
	v fn (int) int = fn (n int) int {
		f := fn [n] () int {
			return n + 1
		}
		return f()
	}
}

struct Outer {
	Box
	name string
}

fn main() {
	o := Outer{ name: 'a' }
	println(o.v(4))
}
