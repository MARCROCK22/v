module shop

pub struct Inner {
pub:
	text string = made('inner')
}

@[params]
pub struct Options {
pub:
	text  string = made('shop')
	inner Inner
	size  int = 3
}

pub struct Handler {
pub:
	run fn (Options) string = show
}

pub fn show(o Options) string {
	return '${o.text} ${o.inner.text} ${o.size}'
}

fn made(value string) string {
	return value + '!'
}

pub struct Other {
pub:
	run fn (&Options) string = show_pointer
}

pub fn show_pointer(o &Options) string {
	return show(*o)
}
