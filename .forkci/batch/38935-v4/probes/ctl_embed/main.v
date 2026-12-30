import other

struct Named {
	other.Named
}

fn (n Named) str() string {
	return 'main named ${n.name}'
}

struct Item {
	other.Item
}

fn main() {
	n := Named{other.named()}
	i := Item{other.item()}
	println('${n} ${n.str()} ${n.twice()} ${other.named().twice()}')
	println('${i.twice()} ${i.n}')
	println([n])
}
