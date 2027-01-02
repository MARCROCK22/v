module withstr

// Mirrors `json2.Any`: `str` methods on the sum type, its array and its map.
pub type Any = []Any | map[string]Any | int | string

pub fn (a []Any) str() string {
	return 'withstr-array'
}

pub fn (m map[string]Any) str() string {
	return 'withstr-map'
}

pub fn (a Any) str() string {
	return 'withstr-any'
}

pub struct Point {
pub:
	x int
}

pub fn (p Point) str() string {
	return 'withstr-point'
}

pub enum Color {
	red
}

pub fn (c Color) str() string {
	return 'withstr-color'
}

pub type Label = int

pub fn (l Label) str() string {
	return 'withstr-label-${int(l)}'
}

pub type Width = int

pub fn (w Width) str() string {
	return 'withstr-width-${int(w)}'
}

pub struct Item {
pub:
	label Label
	width Width
}

pub fn label_texts() []string {
	x := Label(7)
	return ['${x}', x.str(), '${Label(7)}', Label(7).str()]
}

pub fn width_texts() []string {
	x := Width(8)
	return ['${x}', x.str(), '${Width(8)}', Width(8).str()]
}

pub fn item_text() string {
	return Item{
		label: 7
		width: 8
	}.str()
}

fn next_label(n int) Label {
	return Label(n + 1)
}

fn texts_of_param(l Label) []string {
	return ['${l}', l.str()]
}

fn texts_of_mut_param(mut l Label) []string {
	l = Label(7)
	return ['${l}', l.str()]
}

pub fn texts_of_label_values(seven int) []string {
	called := next_label(6)
	matched := match seven {
		7 { Label(7) }
		else { Label(1) }
	}
	text_of_literal_param := fn (l Label) string {
		return '${l}'
	}
	mut changed := Label(1)
	mut texts := ['${called}', called.str(), '${matched}', matched.str()]
	texts << texts_of_param(Label(7))
	texts << texts_of_mut_param(mut changed)
	texts << text_of_literal_param(Label(7))
	return texts
}

fn text_of_width(w Width) string {
	next := next_width(w)
	return '${w} ${next}'
}

fn next_width(w Width) Width {
	return Width(int(w) + 1)
}

pub fn width_text() string {
	return text_of_width(Width(8))
}

fn texts_of_mut_width(mut w Width) []string {
	w = Width(8)
	return ['${w}', w.str()]
}

pub fn (mut w Width) bump_text() string {
	w = Width(int(w) + 1)
	return '${w}'
}

pub fn mut_width_texts() []string {
	mut w := Width(1)
	mut texts := texts_of_mut_width(mut w)
	texts << w.bump_text()
	return texts
}

pub fn label_in_generic[T](v T) string {
	_ = v
	make := fn () Label {
		return Label(7)
	}
	l := make()
	return '${l}'
}

pub struct LabelBox[T] {
pub:
	val   T
	label Label
}

pub fn generic_box_text() string {
	b := LabelBox[int]{
		val:   1
		label: Label(7)
	}
	return '${b}'
}
