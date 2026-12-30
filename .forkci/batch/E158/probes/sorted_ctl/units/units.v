module units

pub type Degree = f64

pub fn ordered[T](list []T) []T {
	return list.sorted()
}
