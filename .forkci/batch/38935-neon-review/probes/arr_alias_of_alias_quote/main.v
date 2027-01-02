type Tag = string

fn (t Tag) str() string {
	return '#' + string(t)
}

type Label = Tag

type RTag = rune

fn (r RTag) str() string {
	return 'R'
}

type RLabel = RTag

fn labels() []Label {
	return [Label(Tag('t'))]
}

fn rlabels() []RLabel {
	return [RLabel(RTag(`a`))]
}

fn main() {
	println('${labels()}')
	println(labels().str())
	println('${rlabels()}')
	println(rlabels().str())
}
