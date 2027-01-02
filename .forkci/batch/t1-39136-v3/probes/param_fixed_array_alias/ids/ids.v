module ids

pub type Id = int

pub fn (i Id) str() string {
	return 'ids(${int(i)})'
}

fn show_fix(xs [2]Id) {
	println(xs)
}

pub fn run() {
	show_fix([Id(7), Id(8)]!)
}
