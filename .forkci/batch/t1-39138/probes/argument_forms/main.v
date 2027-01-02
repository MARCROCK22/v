fn wrap[T](x T) []T {
	return [x]
}

fn text(s string) string {
	return s
}

struct Printer {
	prefix string
}

fn (p Printer) line(s string) string {
	return p.prefix + s
}

fn returned[T](x T) string {
	return text(wrap(x).str())
}

fn show[T](x T) {
	println(text(wrap(x).str()))
	a := text(wrap(x).str())
	println(a)
	p := Printer{'> '}
	println(p.line(wrap(x).str()))
	b := p.line(wrap(x).str())
	println(b)
	println(text('' + wrap(x).str()))
	println(returned(x))
	if text(wrap(x).str()).len == 3 {
		println('three')
	}
}

fn main() {
	show(1)
	show(2)
}
