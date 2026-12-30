fn twice[T](v T) T {
	return v + v
}

fn wrap[T](v T) []T {
	return [v]
}

fn plain(v int) int {
	return v + v
}

struct Box[T] {
	value T
}

fn box[T](v T) Box[T] {
	return Box[T]{v}
}

fn all() {
	_ = twice(1)
	_ = wrap(1)
	_ = plain(1)
	_ = box(1)
}

const x = [[1, 2], [3]].map(|r| r.map(|v| v * 2))

fn main() {
	all()
	println(x)
	println(x[0][0] + 1)
}
