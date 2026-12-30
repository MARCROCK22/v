module lib

pub struct Own {
pub:
	name string = 'l'
}

pub fn f() string {
	return Own{}.name + 'y'
}
