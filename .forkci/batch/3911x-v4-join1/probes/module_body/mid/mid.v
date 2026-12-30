module mid

pub struct Own {
pub:
	name int = 5
}

pub fn sum() int {
	return Own{}.name + 1
}
