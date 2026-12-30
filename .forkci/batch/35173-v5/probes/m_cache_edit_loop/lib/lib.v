module lib

fn show[T](value T) string {
	return 'lib ${value}'
}

pub struct Command {}

pub fn (c Command) run() string {
	return show(4)
}

pub fn all() string {
	mut r := ''
	$for m in Command.methods { r += Command{}.$m() }
	return r
}

pub fn plain() string {
	return 'plain'
}

pub struct Opt {
pub:
	text string = show(5)
}
