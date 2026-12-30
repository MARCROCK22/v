module lib

pub struct Thing {
pub:
	name string
}

pub fn f[T](b T) int {
	c := b.get()
	d := c.twice()
	return d.n
}
