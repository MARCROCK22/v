fn next(mut calls []int) ?int {
	calls << calls.len
	if calls.len % 2 == 0 {
		return calls.len
	}
	return none
}

fn value() int {
	mut calls := []int{}
	mut n := 5
	n += next(mut calls) or { 10 }
	n += next(mut calls) or { 10 }
	return n * 10 + calls.len
}

fn main() {
	println(value())
}
