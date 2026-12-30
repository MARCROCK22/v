fn show[T](x T) {
	println('${T.name}: ${x}')
}

fn same[T](a T, b T) string {
	return T.name
}

fn count[T](x T, list []T) string {
	return '${T.name} ${list.len}'
}

fn id[T](x T) T {
	return x
}

type Val = []int | string

fn run[T](v T) {
	if v is []int {
		show(v[0])
		show(v[..1])
	}
}

fn main() {
	run(Val([1, 2]))
}
