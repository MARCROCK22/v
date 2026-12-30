module main

import m

fn render() string {
	return $tmpl('t.txt')
}

fn main() {
	println(render())
}
