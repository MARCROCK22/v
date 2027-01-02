fn make_pair[T](a T, b T) [2]T {
	return [a, b]!
}

fn fmt_any[T](x T) string {
	return '${x}'
}

const g_ints = make_pair(1, 2)
const g_strs = make_pair('x', 'y')

fn main() {
	println('${g_ints}')
	println(fmt_any(g_ints))
	println('${g_strs}')
	println(fmt_any(g_strs))
}
