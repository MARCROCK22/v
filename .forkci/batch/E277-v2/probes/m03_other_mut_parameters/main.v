fn apply(x int, f fn (int) int) int {
	return f(x)
}

fn grow(mut xs []int, x int) int {
	xs << x
	return x
}

fn set(mut xs [2]int, x int) int {
	xs[0] = x
	return x
}

struct P {
mut:
	n    int
	list []int
}

fn (mut p P) add(x int) int {
	p.n += x
	p.list << x
	return x
}

fn of_a_struct(mut p P) int {
	return apply(2, |x| p.n + p.add(x) + p.n)
}

fn of_a_struct_in_a_literal(mut p P) int {
	return apply(2, |x| p.n + apply(x, fn [mut p] (y int) int {
		return p.add(y)
	}) + p.list.len)
}

fn of_a_map(mut m map[string]int) int {
	return apply(2, |x| m.len + apply(x, fn [mut m] (y int) int {
		m['b'] = y
		return y
	}) + m.len)
}

fn main() {
	mut p := P{}
	of_a_struct(mut p)
	println(p)
	of_a_struct_in_a_literal(mut p)
	println(p)
	mut m := {
		'a': 1
	}
	of_a_map(mut m)
	println(m)
}
