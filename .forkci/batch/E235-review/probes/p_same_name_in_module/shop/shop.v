module shop

@[params]
pub struct Options {
pub:
	text string = made('shop')
}

pub struct Handler {
pub:
	run fn (Options) string = show
}

fn show(o Options) string {
	return o.text
}

fn made(value string) string {
	return value + '!'
}
