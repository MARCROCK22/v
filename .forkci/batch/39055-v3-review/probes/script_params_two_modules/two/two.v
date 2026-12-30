module two

pub struct Item {
pub:
	text string = mark('item')
}

@[params]
pub struct Options {
pub:
	text string = mark('options')
}

pub interface Runner {
	run(o Options) string
}

pub struct Task {}

pub fn (t Task) run(o Options) string {
	return o.text
}

fn mark(value string) string {
	return 'two ${value}'
}
