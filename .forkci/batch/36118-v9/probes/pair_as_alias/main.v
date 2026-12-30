module main

import lib

type Ban = int

fn main() {
	println(int(lib.first(Ban(7))))
	println(int(lib.second(Ban(8))))
}
