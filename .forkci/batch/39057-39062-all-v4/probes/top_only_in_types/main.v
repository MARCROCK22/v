module main

import user



pub fn text() string {
	s := "${sizeof(Row)} ${Row{}.cells.len} ${Row{}.wide.len}"
	return s
}

fn main() {
	println(text())
	println(user.text())
}
