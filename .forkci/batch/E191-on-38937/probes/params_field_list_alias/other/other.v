module other

pub struct Box[T] {
pub mut:
	k int = 9
	a T
	l []T = []T{len: 2}
}

pub fn f() string {
	b := Box[int]{
		l: [3, 4]
	}
	mut n := 0
	for x in b.l {
		n += x
	}
	return '${n} ${b.l[1]} ${b.l}'
}
