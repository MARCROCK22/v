module lib

pub fn f[T, U](a T, u U) string {
	c := a.color()
	return '${c}|${u}'
}
