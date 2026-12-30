type Id = int

fn (i Id) label(s string) string {
	return s + int(i).str()
}

fn main() {
	i := Id(7)
	p := &i
	f := p.label
	println(f('is '))
}
