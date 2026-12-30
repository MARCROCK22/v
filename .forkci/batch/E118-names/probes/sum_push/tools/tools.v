module tools

pub const push = work

pub type Value = int | string

pub fn work(v Value) string {
	return if v is int { 'int' } else { 'string' }
}

pub fn run() {
	println(push(1))
	println(push('a'))
}
