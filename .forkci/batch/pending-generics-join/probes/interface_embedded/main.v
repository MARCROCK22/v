interface Speaker {
	speak(n int) string
}

struct User {
	name string
}

fn (u User) speak(n int) string {
	return '${u.name}${n}'
}

interface Loud {
	Speaker
	shout() string
}

fn (u User) shout() string {
	return u.name.to_upper()
}

fn (l Loud) tag[T](x T) string {
	return l.shout() + ':${x}'
}

fn main() {
	l := Loud(User{'u'})
	f := l.speak
	println(f(1))
	h := l.tag[int]
	println(h(5))
}
