module ids

pub type Id = int

pub fn (i Id) str() string {
	return 'ids(${int(i)})'
}

fn show_map(m map[string]Id) {
	println(m)
}

pub fn run() {
	show_map({
		'k': Id(7)
	})
}
