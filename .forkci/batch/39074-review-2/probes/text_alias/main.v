type Word = string

fn main() {
	f := fn (mut a ?Word) string {
		h := fn [a] () string {
			return string(a or { return 'none' })
		}
		return h()
	}
	mut p := ?Word(Word('abc'))
	println(f(mut p))
	p = none
	println(f(mut p))
}
