module m

pub struct Circle {
pub:
	r int = 7
}

fn run(f fn (Circle) int) int {
	return f(Circle{})
}

pub struct Box {
pub:
	k int
	v int = run(fn (c Circle) int {
		return c.r + [1].map(it)[0]
	})
}
