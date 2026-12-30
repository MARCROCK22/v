module other

pub struct Box[T] {
pub:
	v T
	t string
}

const boxes = [Box[int]{ v: 4, t: 'a' }]

pub fn f() string {
	return '${boxes[0].v} ${boxes[0].t}'
}
