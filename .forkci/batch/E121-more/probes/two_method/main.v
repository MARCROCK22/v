fn kind[T](x T) string {
	return T.name
}

fn show[T](x T) string {
	return '${T.name}: ${x}'
}

fn same[T](a T, b T) string {
	return T.name
}

fn count[T](x T, list []T) string {
	return '${T.name} ${list.len}'
}

fn turned[T](list []T, x T) string {
	return '${T.name} ${list.len}'
}

struct Host {}

fn (h Host) count_in[T](x T, list []T) string {
	return '${T.name} ${list.len}'
}

fn run[T](h Host, o ?[]T, l []?T) {
	if o != none {
		println(h.count_in(o[0], l))
	}
}

fn main() {
	run(Host{}, ?[]int([5]), [?int(1), none])
}
