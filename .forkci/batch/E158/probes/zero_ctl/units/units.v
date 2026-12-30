module units

pub type Degree = f64

pub fn zero[T](a T) string {
	b := T{}
	list := []T{len: 2}
	return '${b == a} ${list.len} ${list[0] == b}'
}
