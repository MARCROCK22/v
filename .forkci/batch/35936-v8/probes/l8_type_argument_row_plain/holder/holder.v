module holder

import gen
import maps.zone

pub fn show() string {
	return '${gen.size[[zone.limit]zone.Row]()}'
}
