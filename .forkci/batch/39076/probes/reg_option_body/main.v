fn show[T](x T) {
	println('${T.name}: ${x}')
}

fn kind[T](x T) string {
	return T.name
}

fn id[T](x T) T {
	return x
}

fn same[T](a T, b T) string {
	return T.name
}

fn opt[T](x ?T) string {
	return T.name
}

fn first[T](a []T) string {
	return T.name
}

fn count[T](all ...T) string {
	return '${T.name} ${all.len}'
}

fn unwrap[T](x T, d int) int {
	$if T is $option {
		return x or { d }
	} $else {
		return x
	}
}

fn run[T](o ?T) {
	if o != none {
		println(unwrap(o, 7))
	}
}

fn main() {
	run(?int(3))
}
