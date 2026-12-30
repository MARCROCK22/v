struct Plain {
	n int
}

fn (p Plain) str() string {
	return 'p${p.n}'
}

fn main() {
	v := &Plain{1}
	link := &v
	println('${link}' != '')
}
