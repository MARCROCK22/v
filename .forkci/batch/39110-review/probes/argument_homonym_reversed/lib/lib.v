module lib

pub struct Own {
pub:
	name int = 5
}

pub fn f[T]() string {
	return T{}.name + 'x'
}
