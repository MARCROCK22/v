import other

type Item = int

fn (i Item) secret() string {
	return 'main ${int(i)}'
}

fn main() {
	other.show()
	println(Item(4).secret())
}
