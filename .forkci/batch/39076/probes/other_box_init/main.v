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

struct Box[T] {
	v T
}

fn run[T](o ?T) {
	if o != none {
		b := Box{
			v: o
		}
		println(b.v)
		println(kind(b.v))
	}
}

fn main() {
	run(?int(3))
}
