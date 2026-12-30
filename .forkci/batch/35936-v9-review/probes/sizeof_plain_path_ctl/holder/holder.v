module holder

import forms.shapes

pub struct Rows {
	plain [sizeof(shapes.Row)]u8
}

pub fn show() string {
	return '${sizeof(Rows)}'
}
