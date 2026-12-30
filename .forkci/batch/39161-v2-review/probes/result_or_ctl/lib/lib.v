module lib

pub struct Spot {
pub:
	name string
}

pub fn f[T](a T, b T) string {
	c := a.check() or { return err.msg() }
	d := c + b
	return '${d.x}'
}
