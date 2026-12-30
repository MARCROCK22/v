module lib

pub enum Mode {
	off
	on = 4
}

pub fn f() {
	$for v in Mode.values {
		println('${v.name} ${int(v.value)}')
	}
}
