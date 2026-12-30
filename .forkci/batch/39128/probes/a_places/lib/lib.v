module lib

pub enum Mode {
	off
	on = 4
}

pub fn Mode.num() int {
	return 4
}

pub fn f() string {
	a := []int{len: 2, init: Mode.num()}
	mut n := Mode.num()
	if Mode.num() == 4 {
		n += Mode.num()
	}
	w := match Mode.num() {
		4 { 'on' }
		else { 'off' }
	}
	return '${Mode.num()} ${a} ${n} ${w}'
}
