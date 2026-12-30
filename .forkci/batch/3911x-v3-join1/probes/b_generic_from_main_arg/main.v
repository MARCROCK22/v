import lib

enum Mode {
	y
	on
}

fn main() {
	println(lib.get[Mode](1) or { Mode.y })
	println(lib.get[lib.Mode](4) or { lib.Mode.off })
}
