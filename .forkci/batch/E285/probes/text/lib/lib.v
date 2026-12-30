module lib

pub fn f[T](a T, b T) string {
	c := a + b
	return '${c} ${typeof(c).name}'
}
