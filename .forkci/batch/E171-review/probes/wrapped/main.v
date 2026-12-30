const size = 2

struct Box[T] {
	value T
}

struct Holder {
	maybe ?[size]Box[int]
	plain [size]Box[int]
}

fn make(n int) [size]Box[int] {
	return [size]Box[int]{init: Box[int]{index + n}}
}

fn find(n int) ?[size]Box[int] {
	if n == 0 {
		return none
	}
	return [size]Box[int]{init: Box[int]{index + n}}
}

fn load(n int) ![size]Box[int] {
	if n == 0 {
		return error('zero')
	}
	return make(n)
}

fn total(boxes [size]Box[int]) int {
	mut sum := 0
	for b in boxes {
		sum += b.value
	}
	return sum
}

fn main() {
	println(total(make(3)))
	if a := find(4) {
		println(total(a))
	}
	if _ := find(0) {
		println('wrong')
	} else {
		println('none')
	}
	b := load(5) or { panic(err) }
	println(total(b))
	h := Holder{
		maybe: make(6)
		plain: make(7)
	}
	if m := h.maybe {
		println(total(m))
	}
	println(total(h.plain))
	println(make(1) == make(1))
	println(make(1) == make(2))
}
