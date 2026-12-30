module lib

pub enum Mode {
	off
	on = 4
}

pub fn f() {
	m := Mode.on
	println(m)
	println(m == Mode.on)
	println(int(m))
	println([Mode.on])
	println('${Mode.on}')
}
