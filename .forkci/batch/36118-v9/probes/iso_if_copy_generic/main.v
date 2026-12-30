struct Bound[T] {
	proto T
}

struct Free {
	n int
}

type Act = Bound[int] | Free

fn pick[S, T](s S, other T) T {
	if s is Bound[T] {
		b := s
		return b.proto
	}
	return other
}

fn main() {
	println(pick(Act(Bound[int]{ proto: 7 }), 1))
	println(pick(Act(Free{}), 1))
}
