module lib

pub struct Own {
pub:
	name int = 5
}

pub fn f() int {
	return Own{}.name + 2
}
