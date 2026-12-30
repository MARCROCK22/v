module calc

const println = join

fn join(a int, b string) string {
	return '${a}${b}'
}

pub fn get() string {
	return println(1, 'm')
}
