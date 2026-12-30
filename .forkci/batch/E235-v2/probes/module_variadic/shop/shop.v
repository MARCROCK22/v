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

pub fn join(all ...Options) string {
	return all.map(show(it)).join(',')
}
