extends Node

signal PatientAdded(patient)

var patients_array: Array[Patient]
var max_patients: int = 10
var patient_counter: int = 0
var current_patient: Patient
