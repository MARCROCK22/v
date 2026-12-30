module m

pub struct Tag {}

pub fn (t Tag) type_name() string {
	return 'own method'
}

pub struct Box {
pub:
	v string = Tag{}.type_name()
}
