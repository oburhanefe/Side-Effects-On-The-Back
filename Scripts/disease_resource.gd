class_name DiseaseResource extends Resource

enum Diseases {
	HIGH_FEVER,
	NAUSEA,
	HEADACHE,
	RUNNY_NOSE,
	INTERNAL_BLEEDING,
	FATIGUE
}

@export var curr_disease: Diseases
