interface Speaker {
	speak() string
}

struct User {
	name string
}

fn (u User) speak() string {
	return 'i am ' + u.name
}

fn (v Speaker) tag[T](x T) string {
	return '${v.speak()}:${x}'
}

fn run[T](x T) {
	v := Speaker(User{'u'})
	f := v.tag[T]
	println(f(x))
}

fn main() {
	run(5)
	run('x')
}
