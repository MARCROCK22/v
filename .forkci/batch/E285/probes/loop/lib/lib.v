module lib

pub fn f[T](l []T) T {
	mut sum := l[0]
	for i in 1 .. l.len {
		sum = sum + l[i]
	}
	return sum
}
