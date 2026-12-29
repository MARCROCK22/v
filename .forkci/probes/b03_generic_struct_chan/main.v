struct Box[T] {
	v T
}

fn run[T](x T) {
	mk := fn [T](x T) Box[T] {
		return Box[T]{
			v: x
		}
	}
	b := mk[T](x)
	println(b.v)
	println(mk[T](x).v)
	boxes := fn [T](x T) []Box[T] {
		return [Box[T]{
			v: x
		}]
	}
	println(boxes[T](x)[0].v)
	ch := fn [T](x T) chan T {
		c := chan T{cap: 1}
		c <- x
		return c
	}
	c := ch[T](x)
	println(<-c)
	ref := fn [T](x T) &Box[T] {
		return &Box[T]{
			v: x
		}
	}
	println(ref[T](x).v)
}

fn main() {
	run(1)
	run('s')
}
