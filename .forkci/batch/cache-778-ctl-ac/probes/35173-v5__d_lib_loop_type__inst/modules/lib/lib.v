module lib

fn show[T](value T) string {
	return 'lib ${value}'
}

pub struct Command {}

pub fn (c Command) run() string {
	return show(4)
}
