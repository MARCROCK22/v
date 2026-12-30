struct Vec {
	y int
}

struct Box[T] {
	v T
}

fn show[T](x T) {
	f := fn [T](y T) Box[T] {
		return Box[T]{y}
	}
	println(f[T](x).v)
	println(x)
}

fn main() {
	show(7)
}
