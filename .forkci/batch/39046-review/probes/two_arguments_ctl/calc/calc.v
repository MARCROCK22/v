module calc

const act = join

fn join(a int, b string) string {
	return '${a}${b}'
}

pub fn get() string {
	return act(1, 'm')
}
