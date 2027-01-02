type Id = int

fn (i Id) say() string {
	return 'say(${int(i)})'
}

interface Speaker {
	say() string
}

fn speak(s Speaker) string {
	return s.say()
}

fn same[T](x T) T {
	return x
}

fn main() {
	println(speak(same(Id(2))))
}
