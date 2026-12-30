module units

pub type Degree = f64

pub fn grow[T](a T) T {
	mut b := a.clone()
	b << a[0]
	return b
}
