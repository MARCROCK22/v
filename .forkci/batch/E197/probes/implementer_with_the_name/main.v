interface Speaker {
	speak(n int) string
}

struct User {
	name string
}

fn (u User) speak(n int) string {
	return '${u.name}${n}'
}

fn (u User) tag(x int) string {
	return 'own ${x}'
}

fn (s Speaker) tag[T](x T) string {
	return s.speak(0) + ':${x}'
}

fn main() {
	u := User{'u'}
	s := Speaker(u)
	h := s.tag[int]
	println(h(5))
	g := u.tag
	println(g(5))
}
