module holder

import forms.shapes as zone

pub struct Rows {
	plain [sizeof(zone.Row)]u8
}

pub fn show() string {
	return '${sizeof(Rows)}'
}
