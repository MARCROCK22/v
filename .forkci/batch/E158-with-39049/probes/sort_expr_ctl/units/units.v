module units

pub type Degree = f64

pub fn ordered[T](list []T) []T {
	mut l := list.clone()
	l.sort(a > b)
	return l
}
