struct Box {
	v fn (int) int = fn (n int) int {
		f := fn [n] () int {
			return n + 1
		}
		return f()
	}
}

fn make[T](n T) Box {
	return Box{}
}

fn main() {
	println(make(1).v(4))
	println(make('a').v(4))
}
