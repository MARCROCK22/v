module shapes

pub struct Holder[T] {
pub mut:
	value T
}

pub fn (h Holder[T]) name() string {
	return T.name
}

pub fn (mut h Holder[T]) set(value T) {
	h.value = value
}

pub fn (h Holder[T]) get() T {
	return h.value
}

pub type Boxed[T] = Holder[T]

pub struct Label {
pub mut:
	text string
}

pub fn (l Label) show() string {
	return 'label ${l.text}'
}

pub type LabelAlias = Label

pub struct Outer {
	Boxed[string]
	LabelAlias
}
