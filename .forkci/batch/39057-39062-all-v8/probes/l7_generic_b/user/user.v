module user

import maps.zone
import holder

pub fn show() string {
	return '${holder.Box[u8]{}.data.len} ${sizeof(holder.Box[u16])} ${holder.made(u8(1)).len} ${holder.made(true)}'
}
