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

struct Doc {
	x int
	name string
}

fn run[T](o ?T) {
	if o != none {
		show(o.x)
		show(o.name)
		println(kind(o))
	}
}

fn plain(o ?Doc) {
	if o != none {
		show(o.x)
		show(o.name)
		println(kind(o))
	}
}

fn main() {
	run(?Doc(Doc{
				x: 1
				name: 'n'
			}))
	plain(?Doc(Doc{
				x: 1
				name: 'n'
			}))
}
