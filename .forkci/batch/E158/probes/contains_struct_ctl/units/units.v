module units

pub type Degree = f64

pub fn find[T](list []T, x T) string {
	return '${list.contains(x)} ${list.index(x)} ${x in list}'
}
