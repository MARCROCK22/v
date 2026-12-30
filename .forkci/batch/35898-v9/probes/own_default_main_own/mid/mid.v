module mid

pub struct Own {
pub:
	name string = 'mid'
}

pub struct G[T] {
pub:
	t T
	l []Own = []Own{len: 2}
}

pub struct Outer[T] {
pub:
	t     T
	inner G[int] = G[int]{}
}
