module other

pub struct Box[T] {
pub:
	s int = int(sizeof(T))
	a T
}

pub fn f() string {
	return '${Box[i64]{}.s} ${Box[u8]{}.s}'
}
