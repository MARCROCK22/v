fn kind[T](x T) string {
	_ = x
	return T.name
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
