module lib

fn show[T](value T) string {
	return 'lib ${value}'
}

pub struct Opt {
pub:
	text string = show(4)
}
