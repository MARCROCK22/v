struct Call[T] {
	f fn (T) T = unsafe { nil }
}

fn (c Call[T]) run(x T) T {
	return c.f(x)
}

fn make[T](x T, f fn (T) T) T {
	return Call{
		f: f
	}.run(x)
}

fn main() {
	println(make(2, fn (n int) int {
		return n * 2
	}))
}
