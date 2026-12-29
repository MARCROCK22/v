fn plain(x ?int) string {
	return if v := x { 'some ${v}' } else { 'none' }
}

fn main() {
	mut o := ?int(3)
	f := fn [mut o] () string {
		return plain(o)
	}
	println(f())
	o = none
}
