import m

fn main() {
	first := fn () int {
		return 99
	}
	println(m.draw(m.Cfg{}))
	println(first())
}
