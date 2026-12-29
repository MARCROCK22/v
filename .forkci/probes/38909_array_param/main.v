fn apply[A, B](f fn (A) B, x A) B {
	return f(x)
}

fn run[T](x T) []T {
	pair := fn [T](x T) []T {
		return [x, x]
	}
	return apply(pair, x)
}

fn main() {
	println(run(1))
}
