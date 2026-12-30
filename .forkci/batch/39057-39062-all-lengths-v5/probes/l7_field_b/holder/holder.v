module holder

import draw.zone

pub type Cells = [zone.limit]int

pub struct Rows {
pub:
	plain  [zone.limit]int
	named  Cells
	deep   [zone.limit][zone.wide]u8
	shared [int(zone.Size.big)]u8
}
