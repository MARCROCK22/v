module user

import draw.zone
import holder

pub fn show() string {
	f := holder.getter()
	return '${f().len} ${f()}'
}
