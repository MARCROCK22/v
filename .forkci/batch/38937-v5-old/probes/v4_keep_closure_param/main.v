import m

fn main() {
	f := fn (size string) string {
		b := m.Box{}
		return '${b.i.a} ${b.i.b} ${b.cb()} ${size}'
	}
	println(f('p'))
}
