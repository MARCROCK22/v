module main

import other

fn pick(limit int, x int) string {
	return match x {
		limit { 'limit' }
		9 { 'nine' }
		else { 'else' }
	}
}

fn main() {
	println(pick(1, 9))
	println(pick(1, 1))
	println(other.get())
}
