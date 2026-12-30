module lib

pub fn f[T](l []T) int {
	mut n := 0
	for x in l {
		y := x + x
		n += int(y - x)
	}
	return n
}
