module lib

pub enum Mode {
	off
	on = 4
}

pub fn f() {
	println(Mode.from(4) or { Mode.off })
	println(Mode.from_string('on') or { Mode.off })
}
