module lib

pub enum Mode {
	off
	on = 4
}

pub fn (m Mode) label() string {
	return 'lib ${int(m)}'
}

fn apply[T](x T, g fn (T) string) string {
	return g(x)
}

pub fn f() string {
	return apply(Mode.on, Mode.label)
}
