module units

pub type Degree = f64

pub fn text[T](a T) string {
	return '${a} ' + a.str()
}
