module lib

pub enum Mode {
	off
	on = 4
}

pub struct Box {
pub:
	k int = match 1 {
		1 { 2 }
		else { 3 }
	}
	m Mode = Mode.on
	n int = int(Mode.on)
}
