module lib

pub struct Own {
pub:
	name string = 'l'
}

pub fn f[T]() int {
	return T{}.name + 1
}
