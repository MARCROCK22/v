module units

pub type Degree = f64

pub fn call[T](a T) int {
	mut b := a
	b.grow()
	return b.x + a.sum()
}
