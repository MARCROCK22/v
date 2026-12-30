struct Receiver {
	n int = 7
}

type Lists = []int | []string

fn (r Receiver) many[T Lists](list ...T) string {
	return '${T.name} ${list.len}'
}

fn main() {
	r := Receiver{}
	println(r.many([1, 2], [3]))
	println(r.many(['a']))
}
