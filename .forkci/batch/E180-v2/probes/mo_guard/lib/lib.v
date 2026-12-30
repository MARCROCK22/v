module lib

pub struct Doc {
pub:
	size int
}

pub fn show[T](x T) string {
	return '${T.name}: ${x}'
}

pub fn run[T](x T, o ?Doc) {
	if o == none {
		return
	}
	println(show(o.size))
	println(x)
}
