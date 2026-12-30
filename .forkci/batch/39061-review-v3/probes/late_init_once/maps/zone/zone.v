module zone

pub struct Shared {
pub mut:
	label string
	id    int
}

fn init() {
	println('init')
}
