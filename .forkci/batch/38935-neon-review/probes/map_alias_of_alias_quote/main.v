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

fn by_label() map[string]Label {
	return {
		'k': Label(Tag('t'))
	}
}

fn label_key() map[Label]int {
	return {
		Label(Tag('t')): 1
	}
}

fn by_rlabel() map[string]RLabel {
	return {
		'k': RLabel(RTag(`a`))
	}
}

fn main() {
	println('${by_label()}')
	println(by_label().str())
	println('${label_key()}')
	println('${by_rlabel()}')
}
