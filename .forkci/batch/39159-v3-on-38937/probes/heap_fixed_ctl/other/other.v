module other

pub struct Box[T] {
pub:
	v T
	t string
	a [3]int = [7, 8, 9]!
}

pub fn f() string {
	b := &Box[int]{ v: 4, t: 'a', a: [1, 2, 3]! }
	return '${b.v} ${b.t} ${b.a[2]}'
}

pub fn g() string {
	b := &Box[int]{ v: 5, t: 'b' }
	return '${b.v} ${b.t} ${b.a[2]}'
}
