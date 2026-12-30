// a string as payload

fn main() {
	mut p := ?string('abc')
	println(f(mut p))
	p = none
	println(f(mut p))
}

fn f(mut a ?string) string {
	h := fn [a] () string {
		return a or { 'none' }
	}
	return h()
}
