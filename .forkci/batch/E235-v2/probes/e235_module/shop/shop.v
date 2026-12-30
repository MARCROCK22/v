module shop

@[params]
pub struct Options {
pub:
	text string = 'shop'
	size int    = 3
}

pub struct Handler {
pub:
	run fn (Options) string = show
}

fn show(o Options) string {
	return '${o.text} ${o.size}'
}
