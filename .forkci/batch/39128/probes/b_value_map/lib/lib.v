module lib

pub struct Own {
pub:
	n int
}

pub fn Own.make(n int) Own {
	return Own{n + 3}
}

pub fn f() []string {
	return [1, 2].map(Own.make).map(it.n.str())
}
