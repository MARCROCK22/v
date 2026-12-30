module m

pub type Shape = int | string

@[params]
pub struct Cfg {
pub:
	name string = Shape(1).type_name()
}

pub fn draw(c Cfg) string {
	return c.name
}
