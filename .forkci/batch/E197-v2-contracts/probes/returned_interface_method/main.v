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

fn make() fn (int) string {
	v := Speaker(User{'u'})
	return v.tag[int]
}

fn main() {
	f := make()
	println(f(5))
}
