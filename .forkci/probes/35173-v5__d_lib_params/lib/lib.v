module lib

fn show[T](value T) string {
	return 'lib ${value}'
}

@[params]
pub struct Opt {
pub:
	text string = show(4)
}

pub fn text_of(o Opt) string {
	return o.text
}
