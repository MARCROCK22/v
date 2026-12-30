module m

fn first() int {
	return 3
}

fn run(f fn () int) int {
	return f() + 1
}

pub struct Box {
pub:
	n int = run(first)
}
