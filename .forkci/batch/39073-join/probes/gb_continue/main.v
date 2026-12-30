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

fn run[T](all []?T) {
	for x in all {
		if x == none {
			continue
		}
		show(x)
	}
}

fn plain(all []?int) {
	for x in all {
		if x == none {
			continue
		}
		show(x)
	}
}

fn main() {
	run([?int(1), none, 2])
	plain([?int(1), none, 2])
}
