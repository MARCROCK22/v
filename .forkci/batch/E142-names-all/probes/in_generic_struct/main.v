struct Wrap[T] {
	x T
	v fn (int) int = fn (n int) int {
		f := fn [n] () int {
			return n + 1
		}
		return f()
	}
}

fn main() {
	a := Wrap[int]{ x: 1 }
	b := Wrap[string]{ x: 'a' }
	println(a.v(4))
	println(b.v(5))
}
