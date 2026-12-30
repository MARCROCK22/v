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

fn main() {
	mut v := Speaker(User{'u'})
	f := v.tag[int]
	v = Speaker(User{'w'})
	println(f(5))
	println(v.tag[int](5))
}
