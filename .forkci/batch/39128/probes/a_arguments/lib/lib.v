module lib

pub enum Mode {
	off
	on = 4
}

@[params]
pub struct Cfg {
pub:
	k int = 5
}

pub fn Mode.num(m Mode, xs ...int) int {
	mut n := int(m)
	for x in xs {
		n += x
	}
	return n
}

pub fn Mode.find(n int) ?int {
	return if n > 0 { n } else { none }
}

pub fn Mode.make(n int) !int {
	return if n > 0 { n } else { error('no') }
}

pub fn Mode.cfg(c Cfg) int {
	return c.k
}

pub fn f() string {
	a := Mode.find(0) or { 7 }
	b := Mode.make(0) or { 3 }
	return '${Mode.num(.on, 2, 3)} ${a} ${b} ${Mode.cfg()}'
}
