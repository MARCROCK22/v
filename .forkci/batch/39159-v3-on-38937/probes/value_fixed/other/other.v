module other

pub struct Box[T] {
pub:
	v T
	t string
	a [3]int = [7, 8, 9]!
}

pub fn f() string {
	l := [Box[int]{ v: 4, t: 'a', a: [1, 2, 3]! }]
	b := l[0]
	return '${b.v} ${b.t} ${b.a[2]}'
}

pub fn g() string {
	l := [Box[int]{ v: 5, t: 'b' }]
	b := l[0]
	return '${b.v} ${b.t} ${b.a[2]}'
}
