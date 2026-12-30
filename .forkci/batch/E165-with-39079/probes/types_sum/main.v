import show

type Value = int | string

fn (v Value) str() string {
	return match v {
		int { 'number ${v}' }
		string { 'text ${v}' }
	}
}

fn main() {
	println(show.text(Value(1)))
	println(show.text(Value('a')))
}
