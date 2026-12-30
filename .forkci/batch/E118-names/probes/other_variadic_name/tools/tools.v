module tools

pub const join_path = work

pub fn work(a string, parts []string) string {
	return a + parts.join('-')
}

pub fn run() {
	println(join_path('a', ['b', 'c']))
}
