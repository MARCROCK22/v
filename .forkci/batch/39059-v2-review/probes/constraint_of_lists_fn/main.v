type Lists = []int | []string

fn many[T Lists](list ...T) string {
	return '${T.name} ${list.len}'
}

fn main() {
	println(many([1, 2], [3]))
	println(many(['a']))
}
