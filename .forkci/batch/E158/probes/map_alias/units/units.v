module units

pub type Degree = f64

pub fn get[T](a T) int {
	mut n := 0
	for _, v in a {
		n += v
	}
	return n + a['x']
}
