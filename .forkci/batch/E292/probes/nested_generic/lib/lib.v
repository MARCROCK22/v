module lib

pub enum Mode {
	off
	on = 4
}

pub fn Mode.num() int {
	return 4
}

pub fn f[T]() int {
	return g[T]() * 10 + T.num()
}

fn g[T]() int {
	return T.num()
}
