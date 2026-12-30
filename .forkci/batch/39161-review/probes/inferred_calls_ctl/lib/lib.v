module lib

pub struct Point {
pub:
	n int
}

fn same[T](x T) T {
	return x
}

fn last[T](l []T) T {
	return l[l.len - 1]
}

pub fn f[T](a T, b T) T {
	c := same(a + b)
	d := last([a, a + b])
	return c + d - same(a)
}
