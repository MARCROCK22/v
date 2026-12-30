module tools

pub const count = work

pub type Value = int | string

pub fn work(v Value) string {
	return if v is int { 'int' } else { 'string' }
}

pub fn run() {
	println(count(1))
	println(count('a'))
}
