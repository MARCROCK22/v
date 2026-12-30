module calc

pub fn show(v Named) string {
	return show_it(v)
}

pub interface Named {
	name() string
}

fn show_it(v Named) string {
	return 'I am ' + v.name()
}
