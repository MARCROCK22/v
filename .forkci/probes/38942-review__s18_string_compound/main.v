struct Names {
mut:
	list []string
}

fn (names Names) [] (i int) string {
	return names.list[i]
}

fn (mut names Names) []= (i int, value string) {
	names.list[i] = value
}

struct V {
	names Names
}

fn (a V) == (b V) bool {
	mut left := Names{a.names.list.clone()}
	left[0] += '!'
	return left.list[0] == b.names.list[0] + '!'
}

fn main() {
	println(V{Names{['n1']}} in [V{Names{['n1']}}])
	println(V{Names{['n1']}} in [V{Names{['n2']}}])
}
