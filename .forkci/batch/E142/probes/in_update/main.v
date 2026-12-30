struct Box {
	name string
	v fn (int) int = fn (n int) int {
		f := fn [n] () int {
			return n + 1
		}
		return f()
	}
}

fn main() {
	a := Box{ name: 'a' }
	b := Box{ ...a, name: 'b' }
	println('${b.name}${b.v(4)}')
}
