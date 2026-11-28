package com.buyukozkan.patienceservice.mapper;

import com.buyukozkan.patienceservice.dto.PatientResponseDTO;
import com.buyukozkan.patienceservice.model.Patient;

public class PatientMapper {
    public static PatientResponseDTO toDTO(Patient patient) {
        PatientResponseDTO patientDTO = new PatientResponseDTO();

        patientDTO.setId(patient.getId().toString());
        patientDTO.setName(patient.getName());
        patientDTO.setAddress(patient.getAddress());
        patientDTO.setEmail(patient.getEmail());
        patientDTO.setDateOfBirth(patientDTO.getDateOfBirth());

        return patientDTO;
    }
}
