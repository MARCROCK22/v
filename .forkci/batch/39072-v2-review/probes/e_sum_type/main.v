type Val = int | string
type Vals = []Val

fn text(v Vals) string {
	return match v.last() {
		int { 'int' }
		string { 'string' }
	}
}

fn main() {
	vals := Vals([Val(1), Val('b')])
	println(text(vals))
	println(vals.first() is int)
	last := vals.last()
	if last is string {
		println(last + '!')
	}
	println((vals.first() as int) + 1)
}
