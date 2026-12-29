struct Box {}

fn (b Box) name[T](_ T) string {
	return T.name
}

fn name[T](_ T) string {
	return T.name
}

fn main() {
	mut n := 1
	b := Box{}
	f := fn [mut n, b] () {
		println('${b.name([n])} ${name([n])}')
		println('${b.name([5, n])} ${name([5, n])}')
		println('${b.name({
			'k': n
		})} ${name({
			'k': n
		})}')
	}
	f()
}
