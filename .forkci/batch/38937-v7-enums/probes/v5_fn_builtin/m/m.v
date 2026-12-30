module m


pub struct Box {
pub:
	k int
	cb fn () int = fn () int {
		return 9
	}
	v int = int(AttributeKind.number)
}
