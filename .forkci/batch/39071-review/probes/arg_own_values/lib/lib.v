module lib

pub enum Mode {
	off
	on = 4
}

pub fn f[T](v T) string {
	mut s := v.str()
	$for x in T.values {
		s += ' ${x.name}=${int(x.value)}'
	}
	return s
}
