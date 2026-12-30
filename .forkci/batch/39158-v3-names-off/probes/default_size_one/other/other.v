module other

pub struct Box[T] {
pub:
	a T
	n int = int(sizeof(T))
}

pub fn f() string {
	p := Box[u8]{
		a: 1
	}
	return '${p.n}'
}
