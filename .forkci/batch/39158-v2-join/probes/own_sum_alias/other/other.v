module other

pub struct S[T] {
pub:
	y T
}

pub type Box[T] = S[T] | f64

pub fn f() string {
	b := Box[int](S[int]{
		y: 6
	})
	c := Box[int](2.5)
	l := [b, c]
	if b is S[int] && l.len == 2 {
		if c is f64 {
			return '${b.y} ${c}'
		}
	}
	return 'none'
}
