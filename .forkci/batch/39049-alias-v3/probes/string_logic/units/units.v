module units

pub type Degree = f64

pub fn (a Degree) == (b Degree) bool {
	return int(a) == int(b)
}

pub fn (a Degree) < (b Degree) bool {
	return int(a) > int(b)
}

pub fn (a Degree) + (b Degree) Degree {
	return Degree(f64(a) + f64(b) + 100)
}

pub fn same[T](a T, b T) bool {
	return a == b
}

pub fn differ[T](a T, b T) bool {
	return a != b
}

pub fn less[T](a T, b T) string {
	return '${a < b} ${a > b} ${a <= b} ${a >= b}'
}

pub fn has[T](list []T, x T) string {
	return '${x in list} ${list.contains(x)} ${list.index(x)} ${x !in list}'
}

pub fn sorted[T](list []T) []T {
	mut l := list.clone()
	l.sort(a < b)
	return l
}

pub fn total[T](list []T) T {
	mut sum := list[0]
	for x in list[1..] {
		sum += x
	}
	return sum
}

pub fn add[T](a T, b T) T {
	return a + b
}

pub fn add_at[T](list []T, x T) T {
	mut l := list.clone()
	l[0] += x
	mut m := {
		'k': list[1]
	}
	m['k'] += x
	return if m['k'] > l[0] { m['k'] } else { l[0] }
}

pub fn logic[T](a T, b T, c T) string {
	x := if a == b && b == c { 'all' } else { 'not all' }
	y := if a == b || b == c { 'two' } else { 'none' }
	z := !(a < b) && !(b < a)
	return '${x} ${y} ${z}'
}
