module units

pub type Degree = f64

pub fn has[T](list []T, x T) string {
	return '${x in list} ${x !in list}'
}
