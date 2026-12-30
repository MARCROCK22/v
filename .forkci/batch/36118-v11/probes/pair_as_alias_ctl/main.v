module main

import lib

type Zan = int

fn main() {
	println(int(lib.first(Zan(7))))
	println(int(lib.second(Zan(8))))
}
