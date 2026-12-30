fn plain(x ?int) string {
	return if v := x { 'some ${v}' } else { 'none' }
}

fn main() {
	mut o := ?int(3)
	println(plain(o))
	f := fn [mut o] () {
		println(plain(o))
	}
	f()
}
