module calc

pub const act = work

pub type Value = int | string

pub fn work(mut n []string, v Value) {
	n << if v is int { 'int' } else { 'string' }
}

pub fn run() {
	mut a := ['x']
	act(mut a, 2)
	act(mut a, 'y')
	println(a)
}
