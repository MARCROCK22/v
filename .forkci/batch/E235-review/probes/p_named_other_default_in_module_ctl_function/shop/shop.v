module shop

@[params]
pub struct Options {
pub:
	text string = made('shop')
	size int = 3
}

pub struct Handler {
pub:
	run fn (Options) string = show
}

pub fn show(o Options) string {
	return '${o.text} ${o.size}'
}

fn made(value string) string {
	return value + '!'
}
