module lib

pub enum Mode {
	off
	on = 4
}

pub fn Mode.num() int {
	return 4
}

pub fn f() int {
	return Mode.num()
}

pub fn g() string {
	m := Mode.from('on') or { Mode.off }
	return int(m).str()
}
