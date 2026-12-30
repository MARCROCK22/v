module units

pub type Degree = f64

pub fn join[T](list []T) T {
	mut sum := list[0]
	for x in list[1..] {
		sum = sum + x
	}
	return sum
}
