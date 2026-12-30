module tools

pub const zz_act = work

pub fn work(a string, parts []string) string {
	return a + parts.join('-')
}

pub fn run() {
	println(zz_act('a', ['b', 'c']))
}
