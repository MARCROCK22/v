module main

import shape
import os

$if shape.size == 6 {
	fn f() string {
		return os.args[0]
	}
} $else {
	fn f() string {
		return 'f'
	}
}

fn main() {
	println(f())
}
