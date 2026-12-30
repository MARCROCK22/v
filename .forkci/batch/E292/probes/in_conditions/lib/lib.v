module lib

pub enum Mode {
	off
	on = 4
}

pub fn Mode.num() int {
	return 4
}

pub fn f[T]() string {
	if T.num() == 1 {
		return 'one'
	}
	return match T.num() {
		4 { 'four' }
		else { 'other' }
	}
}
