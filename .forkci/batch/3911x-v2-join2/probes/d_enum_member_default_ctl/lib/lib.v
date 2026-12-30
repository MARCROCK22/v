module lib

pub enum Mode {
	off
	on = 4
}

pub enum Level {
	a = int(Mode.on)
}
