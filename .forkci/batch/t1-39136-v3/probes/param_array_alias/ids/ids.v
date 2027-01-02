module ids

pub type Id = int

pub fn (i Id) str() string {
	return 'ids(${int(i)})'
}

fn show_arr(xs []Id) {
	println(xs)
	for x in xs {
		println(x)
	}
}

pub fn run() {
	show_arr([Id(7)])
}
