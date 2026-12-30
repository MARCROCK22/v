import lib

enum Mode {
	y
	on
}

fn main() {
	println(lib.Box{}.n or { lib.Mode.off })
}
