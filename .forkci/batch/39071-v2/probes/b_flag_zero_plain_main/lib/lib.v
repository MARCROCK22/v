module lib

@[flag]
pub enum Mode {
	off
	on
	slow
}

pub fn f() Mode {
	return Mode.zero()
}
