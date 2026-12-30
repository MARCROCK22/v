module calc

const panic = join

fn join(a int, b string) string {
	return '${a}${b}'
}

pub fn get() string {
	return panic(1, 'm')
}
