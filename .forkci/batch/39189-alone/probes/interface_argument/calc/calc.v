module calc

pub const show = show_it

pub interface Named {
	name() string
}

fn show_it(v Named) string {
	return 'I am ' + v.name()
}
