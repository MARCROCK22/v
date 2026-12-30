module lib

pub fn f[T](l []T) T {
	x := l[0] + l[1]
	return x - l[0]
}
