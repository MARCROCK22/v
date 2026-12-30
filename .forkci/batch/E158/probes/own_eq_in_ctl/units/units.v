module units

pub type Degree = f64

pub fn find[T](list []T, x T) string {
	return '${x in list} ${list.index(x)}'
}
