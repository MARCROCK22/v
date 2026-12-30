module units

pub fn grow[T](mut a T, b T) bool {
	a = a + b
	return a == b
}
