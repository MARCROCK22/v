module other

pub struct Box[T] {
pub:
	k int = 9
	a T
}

pub fn f() string {
	l := [Box[int]{ a: 1 }, Box[int]{ a: 4 }]
	return (l[1].k + l[1].a).str()
}
