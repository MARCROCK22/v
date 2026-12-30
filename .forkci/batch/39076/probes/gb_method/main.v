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

struct Printer {}

fn (p Printer) kind[T](x T) string {
	return T.name
}

fn run[T](o ?T) {
	p := Printer{}
	if o != none {
		println(p.kind(o))
	}
}

fn plain(o ?int) {
	p := Printer{}
	if o != none {
		println(p.kind(o))
	}
}

fn main() {
	run(?int(3))
	plain(?int(3))
}
