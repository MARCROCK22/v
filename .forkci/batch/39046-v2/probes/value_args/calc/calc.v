module calc

const inc = add_thousand

fn add_thousand(n int) int {
	return n + 1000
}

struct Handler {
	run fn (int) int @[required]
}

fn add_five(n int) int {
	return n + 5
}

fn apply(f fn (int) int, n int) int {
	return f(n)
}

fn chosen() fn (int) int {
	return inc
}

pub fn get() string {
	h := Handler{
		run: inc
	}
	g := chosen()
	a := [inc]
	mut k := add_five
	k = inc
	return '${apply(inc, 1)} ${h.run(2)} ${g(3)} ${a[0](4)} ${k(5)}'
}
