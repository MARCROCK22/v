fn same[T](value T) T {
	return value
}
struct Amount {
	n  int
	cb fn () string = unsafe { nil }
}

fn named() string {
	return 'named'
}

fn (a Amount) + (b Amount) Amount {
	return Amount{
		n: same(a.n + b.n)
		cb: named
	}
}

fn main() {
	a := Amount{
		n: 1
	}
	println((a + a).cb())
}
