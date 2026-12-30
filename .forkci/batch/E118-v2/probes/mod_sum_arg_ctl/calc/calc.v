module calc

pub const act = work

pub type Value = int | string

pub fn work(mut n []string, v Value) {
	n << if v is int { 'int' } else { 'string' }
}

pub fn run() {
	act2 := act
	mut a := ['x']
	act2(mut a, 2)
	act2(mut a, 'y')
	println(a)
}
