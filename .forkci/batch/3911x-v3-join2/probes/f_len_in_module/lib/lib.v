module lib

pub enum Mode {
	off
	on = 4
}

pub struct Box {
pub:
	m Mode = Mode.on
	n int = int(Mode.on)
}

pub fn text() string {
	b := []Box{len: 1}
	return '${b[0].m} ${b[0].n}'
}
