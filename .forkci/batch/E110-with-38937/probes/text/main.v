import m

fn main() {
	first := fn () string {
		return 'local'
	}
	println(m.Box{}.n)
	println(first())
}
