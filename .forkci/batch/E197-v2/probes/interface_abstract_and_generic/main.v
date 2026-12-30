interface Speaker {
	speak(n int) string
}

struct User {
	name string
}

fn (u User) speak(n int) string {
	return '${u.name}${n}'
}

fn (s Speaker) twice(n int) string {
	return s.speak(n) + s.speak(n)
}

fn (s Speaker) tag[T](x T) string {
	return s.speak(0) + ':${x}'
}

fn main() {
	s := Speaker(User{'u'})
	f := s.speak
	println(f(1))
	g := s.twice
	println(g(2))
	h := s.tag[int]
	println(h(5))
}
