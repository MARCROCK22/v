module lib

pub struct Point {
pub:
	name string
}

pub fn f[T](a T, b T) T {
	return twice(a.next())
}

fn twice[T](a T) T {
	return a + a
}
