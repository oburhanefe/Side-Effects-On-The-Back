class_name Medicines extends Resource

signal MedicineGiven(med: Medicines.Meds)
enum Meds {
	CHILLY_PILLS,
	BARFING_SYRUP,
	PAINMAKERS,
	SNEEZE_TABLET,
	NFAP,
	ENERGY_DRINK
}
@export var given_med: Meds
@export var cure_time: float = 0.1
@export var cost: int
