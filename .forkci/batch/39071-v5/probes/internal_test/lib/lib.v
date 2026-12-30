module lib

pub enum Mode {
	off
	on = 4
}

fn f_in() int {
	return int(Mode.on)
}

pub fn f() int {
	return f_in()
}
