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

fn walk[T](o ?T, n int) {
	if o == none || n == 0 {
		return
	}
	show(o)
	walk(o, n - 1)
	walk[T](o, 0)
}

fn main() {
	walk(?int(3), 2)
}
