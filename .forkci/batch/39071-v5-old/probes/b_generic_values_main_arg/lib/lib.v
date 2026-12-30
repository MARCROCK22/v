module lib

pub enum Mode {
	off
	on = 4
}

pub fn all[T]() {
	$for v in T.values {
		println('${v.name} ${int(v.value)}')
	}
}
