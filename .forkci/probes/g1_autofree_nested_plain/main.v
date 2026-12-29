module main

import user

fn id[T](x T) T {
	return x
}

fn main() {
	println(id(1))
	println(user.run(5))
}
