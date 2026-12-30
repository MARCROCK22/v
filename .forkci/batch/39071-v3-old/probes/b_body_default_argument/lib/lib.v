module lib

pub enum Mode {
	off
	on = 4
}

@[params]
pub struct P {
pub:
	n int = int(Mode.on)
}

pub fn f(p P) int {
	return p.n
}
