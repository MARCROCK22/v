import tools

fn up(s string) string {
	return s.to_upper()
}

fn main() {
	list := [up]
	println(tools.same(list)[0]('x'))
}
