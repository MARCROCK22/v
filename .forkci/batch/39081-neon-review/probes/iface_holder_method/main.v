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

struct Holder[T] {
	value T
}

fn (h Holder[T]) get() T {
	return h.value
}

fn main() {
	println(speak(Holder[Id]{3}.get()))
	h := Holder[Id]{4}
	println(speak(h.get()))
}
