@[generated]
module main

enum generic {
	small
	big
}

fn pick(n int) generic {
	return if n > 5 { generic.big } else { generic.small }
}

fn id[T](x T) T {
	return x
}

fn main() {
	println(id(pick(9)))
	println(id(pick(1)) == generic.small)
}
