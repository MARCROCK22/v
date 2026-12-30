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

interface Named {
	name string
}

struct Dog {
	name string
}

struct Cat {
	name string
}

fn run[T](v T) {
	if v is Dog {
		println(kind(v))
	}
}

fn main() {
	run(Named(Dog{
				name: 'a'
			}))
}
