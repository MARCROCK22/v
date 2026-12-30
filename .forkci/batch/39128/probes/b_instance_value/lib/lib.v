module lib

pub enum Mode {
	off
	on = 4
}

pub fn (m Mode) label() string {
	return 'lib ${int(m)}'
}

pub fn f() string {
	g := Mode.label
	return g(Mode.on)
}
