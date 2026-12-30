// a string as payload

fn main() {
	f := fn (mut a ?string) string {
		h := fn [a] () string {
			return a or { 'none' }
		}
		return h()
	}
	mut p := ?string('abc')
	println(f(mut p))
	p = none
	println(f(mut p))
}
