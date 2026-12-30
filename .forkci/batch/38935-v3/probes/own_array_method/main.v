import other

fn (t []other.Id) first_text() string {
	return 'first ${t[0]}'
}

type Named = map[string]other.Id

fn (n Named) size() int {
	return n.len
}

fn (n Named) str() string {
	return 'Named ${n.len}'
}

type Pair = [2]other.Id

fn (p Pair) str() string {
	return 'Pair'
}

fn main() {
	b := other.box()
	println(b.list.first_text())
	n := Named(b.by_name.clone())
	println('${n} ${n.str()} ${n.size()}')
	p := Pair(b.pair)
	println('${p} ${p.str()}')
	println('${b.by_name} ${b.pair}')
}
