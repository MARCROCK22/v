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

fn test(s Act) string {
	return '${s is Bound[fn (n int) int]} ${s !is Bound[fn (n int) int]}'
}

fn main() {
	println(test(Act(Bound[fn (int) int]{ proto: next })))
	println(test(Act(Free{})))
}
