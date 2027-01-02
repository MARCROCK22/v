import other

type Item = int

fn (i Item) str() string {
	return 'main ${int(i)}'
}

fn main() {
	other.show[Item](4)
	other.show[int](5)
}
