struct Own {
	name int = 5
}

fn main() {
	f := fn () int {
		return Own{}.name + 1
	}
	println(f())
}
