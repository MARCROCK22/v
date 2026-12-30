module units

pub type Degree = f64

pub fn closed[T](a T, b T) bool {
	g := fn [a, b] [T]() bool {
		return a == b
	}
	return g[T]()
}
