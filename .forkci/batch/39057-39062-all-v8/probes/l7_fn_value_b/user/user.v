module user

import maps.zone
import holder

pub fn show() string {
	f := holder.getter()
	return '${f().len} ${f()}'
}
