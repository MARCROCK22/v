module ids

pub type Id = int

pub fn (i Id) str() string {
	return 'ids(${int(i)})'
}

fn show_mut(mut x Id) {
	x = Id(7)
	println(x)
	println('${x}')
	println(x.str())
}

pub fn run() {
	mut v := Id(1)
	show_mut(mut v)
}
