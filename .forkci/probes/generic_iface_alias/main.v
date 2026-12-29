type Id = int

interface Shelf[T] {
	get() T
}

struct UI {
	v Id
}

fn (u UI) get() Id {
	return u.v
}

fn val[T, W](s Shelf[T], w W) string {
	return '${T.name},${W.name}:${s.get()},${w}'
}

fn main() {
	println(val(UI{4}, 5))
}
