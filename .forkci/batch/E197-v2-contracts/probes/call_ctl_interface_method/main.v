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
	v := Speaker(User{'u'})
	println(v.tag[int](5))
	println(v.tag('x'))
}
