import other

struct Value {
	n int
	s string
}

type Both = Value | int

fn main() {
	_ := other.oname('x')
	a := Value{
		n: 1
	}
	b := Value{
		n: 1
	}
	println(a == b)
	println([a] == [b])
	x := Both(a)
	y := Both(b)
	println(x == y)
	println(match x {
		Value { x.n }
		int { -1 }
	})
	println(a)
}
