module lib

pub type Label = string

pub fn f[T](a T, b T) string {
	c := a * b
	return '${c}${c.len}|${c == a * b}'
}
