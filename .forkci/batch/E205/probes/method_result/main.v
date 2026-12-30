struct Pool[T] {
	x T
}

fn (p Pool[T]) pair() []T {
	return [p.x, p.x]
}

fn (p Pool[T]) start() thread []T {
	return spawn p.pair()
}

fn main() {
	p := Pool[int]{3}
	println(p.start().wait())
}
