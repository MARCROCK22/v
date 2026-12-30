module user

import draw.zone
import holder

pub fn show() string {
	return '${zone.limit} ${holder.Rows{}.plain.len} ${sizeof(holder.Rows)}'
}
