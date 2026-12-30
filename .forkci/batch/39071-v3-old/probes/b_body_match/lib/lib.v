module lib

pub enum Mode {
	off
	on = 4
}

pub fn f(m Mode) string {
	return match m {
		Mode.off { 'off' }
		Mode.on { 'on' }
	}
}

pub fn g(m Mode) int {
	return match m {
		.off { int(Mode.off) }
		.on { int(Mode.on) }
	}
}
