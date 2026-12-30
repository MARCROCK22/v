type Word = string

fn f(mut a ?Word) string {
	h := fn [a] () string {
		return string(a or { return 'none' })
	}
	return h()
}

fn main() {
	mut p := ?Word(Word('abc'))
	println(f(mut p))
	p = none
	println(f(mut p))
}
