module other

pub struct Box[K, V] {
pub:
	k K
	v V
	n int = 9
}

pub fn f() string {
	b := Box[int, string]{
		k: 1
		v: 'two'
	}
	return '${b.k} ${b.v} ${b.n} ${Box[int, string]{}.n}'
}
