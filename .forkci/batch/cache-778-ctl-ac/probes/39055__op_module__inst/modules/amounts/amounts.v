module amounts

fn same[T](value T) T {
	return value
}
pub struct Amount {
pub:
	n int
}

pub fn (a Amount) + (b Amount) Amount {
	return Amount{same(a.n + b.n)}
}

pub fn (a Amount) text() string {
	return 'amount ${a.n}'
}
