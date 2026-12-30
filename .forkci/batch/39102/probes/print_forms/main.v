@[generated]
module main

struct generic {
	n int
}

fn make(n int) generic {
	return generic{
		n: n
	}
}

fn id[T](x T) T {
	return x
}

fn name_of[T](x T) string {
	return typeof(x).name
}

fn main() {
	println(id(make(2)))
	println('${id(make(3))}')
	println([id(make(4))])
	println(typeof(id(make(5))).name)
	println(name_of(make(6)))
}
