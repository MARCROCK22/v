struct Bound[T] {
	proto T
}

struct Free {
	n int
}

fn next(n int) int {
	return n + 1
}

type Act = Bound[fn (int) int] | Free

fn test[S, T](s S, _ T) string {
	return '${s is Bound[fn (n T) T]} ${s !is Bound[fn (n T) T]}'
}

fn main() {
	println(test(Act(Bound[fn (int) int]{ proto: next }), 1))
	println(test(Act(Free{}), 1))
}
