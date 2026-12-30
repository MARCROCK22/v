module main

import a.other
import a.server

fn main() {
	other.run()!
	n := server.start()!
	println(n)
}
