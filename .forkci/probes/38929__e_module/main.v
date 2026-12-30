import holders

fn top[A](a A) string {
	h := holders.Holder[string]{
		value: 'q'
	}
	return h.names[string, int](1) + ' ' + h.names[string, A](a) + ' ' + h.names[A](a) + ' ' + holders.inside(a)
}

struct Local {}

fn local[A](a A) string {
	h := holders.Holder[Local]{}
	return h.names[Local, A](a)
}

fn main() {
	h := holders.Holder[string]{
		value: 'q'
	}
	println(h.names[string, int](1))
	println(top(1.5))
	println(top(Local{}))
	println(local(1))
}
