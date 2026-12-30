type Word = string

fn text(mut a ?Word) string {
	if a != none {
		return '${a}${a} ${a.len}'
	}
	return 'none'
}

fn main() {
	mut p := ?Word(Word('abc'))
	println(text(mut p))
	p = none
	println(text(mut p))
}
