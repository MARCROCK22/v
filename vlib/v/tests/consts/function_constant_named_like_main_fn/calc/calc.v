module calc

import helper

// The main module declares a function with the name of each of these constants, and one with
// the name of the function in `half`.
const inc = add_thousand
const describe = describe_number
const again = inc
const checked = add_checked
const is_big = over_hundred
const pick = add_thousand

// These names are also functions of builtin. `exit` and `panic` do not return.
const exit = add_thousand
const panic = add_thousand
const eprintln = describe_number

pub const half = halve
pub const plus = helper.plus

fn add_thousand(n int) int {
	return n + 1000
}

fn describe_number(n int, unit string) string {
	return '${n} ${unit}'
}

fn halve(n int) int {
	return n / 2
}

fn add_checked(n int) !int {
	if n < 0 {
		return error('negative')
	}
	return n + 1000
}

fn over_hundred(n int) bool {
	return n > 100
}

// run calls the constants by their names.
pub fn run() string {
	return '${inc(1)} ${describe(2, 'm')} ${again(3)} ${half(10)} ${plus(6)} ${pick(7)}'
}

// apply calls a constant in a generic function.
pub fn apply[T](value T) string {
	return '${value} ${inc(1)} ${describe(2, 'm')}'
}

// text_of calls a constant that holds a function with a result.
pub fn text_of(n int) string {
	value := checked(n) or { return err.msg() }
	return value.str()
}

fn call(f fn (int) int, n int) int {
	return f(n)
}

// values uses the constants without a call.
pub fn values() string {
	f := inc
	g := describe
	return '${f(1)} ${g(2, 'm')} ${call(inc, 3)} ${[4, 5].map(inc)} ${[6, 600].filter(is_big)}'
}

// in_thread calls a constant in a thread.
pub fn in_thread() int {
	t := spawn inc(1)
	return t.wait()
}

// or_exit calls the constant `exit` in an `or` block.
pub fn or_exit() int {
	return add_checked(-1) or { exit(1) }
}

// or_panic calls the constant `panic` in an `or` block.
pub fn or_panic() int {
	return add_checked(-1) or { panic(2) }
}

// print_name calls a constant with the name of a print function.
pub fn print_name() string {
	return eprintln(3, 'm')
}
