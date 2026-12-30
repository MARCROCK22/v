module ids

pub type Id = int

pub fn (i Id) str() string {
	return 'ids(${int(i)})'
}

pub fn make[T](n int) string {
	y := T(n)
	z := Id(n)
	return '${y} ${T(n)} ${z} ${Id(n)}'
}
