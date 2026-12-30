struct Box[T] {
	v T
}

fn (b Box[T]) text() string {
	return 'box ${b.v}'
}

interface Texted {
	text() string
}

type Value = Box[f64] | Box[int] | string

fn box[T](v T) Box[T] {
	return Box[T]{v}
}

fn texts[T](x T) []Texted {
	return [Texted(box(1)), box(2.5), box(x)]
}

fn values[T](x T) []Value {
	return [Value(box(1)), box(2.5), 'text']
}

fn main() {
	for t in texts(f32(3.5)) {
		println(t.text())
	}
	for v in values(f32(1)) {
		println(match v {
			Box[f64] { 'f64 ${v.v}' }
			Box[int] { 'int ${v.v}' }
			string { v }
		})
	}
}
