module tools

pub const zz_act = work

pub type Value = int | string

pub fn work(v Value) string {
	return if v is int { 'int' } else { 'string' }
}

pub fn run() {
	println(zz_act(1))
	println(zz_act('a'))
}
