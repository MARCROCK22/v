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

fn use(f fn (int) string) {
	println(f(5))
}

fn main() {
	v := Speaker(User{'u'})
	use(v.tag[int])
}
