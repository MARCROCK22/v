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

fn number[T](x T) int {
	return x.n
}

items := [make(1), make(2)]
for item in items {
	println(number(item))
}
for i, item in items {
	println('${i} ${number(item)}')
}
values := {
	'a': make(3)
}
for key, value in values {
	println('${key} ${number(value)}')
}
