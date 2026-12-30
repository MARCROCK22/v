import shapes

struct Label {}

fn (l Label) show() string {
	return 'mine'
}

type LabelAlias = Label

struct Mine {
	LabelAlias
}

struct Theirs {
	shapes.LabelAlias
}

fn main() {
	println(Mine{}.show())
	println(Theirs{}.show())
}
