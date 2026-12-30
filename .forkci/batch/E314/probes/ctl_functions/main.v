type Handler = fn (n int, next []Next) int

type Next = fn (n int) int

type Step = fn (s State) int

type State = map[string]int

fn double(n int) int {
	return n * 2
}

fn main() {
	h := Handler(fn (n int, next []Next) int {
		return next[0](n)
	})
	println(h(4, [Next(double)]))
	s := Step(fn (s State) int {
		return s['a']
	})
	println(s(State({
		'a': 3
	})))
}
