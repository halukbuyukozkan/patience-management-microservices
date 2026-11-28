package com.buyukozkan.patienceservice.service;

import com.buyukozkan.patienceservice.dto.PatientRequestDTO;
import com.buyukozkan.patienceservice.dto.PatientResponseDTO;
import com.buyukozkan.patienceservice.exception.EmailAlreadyExistsException;
import com.buyukozkan.patienceservice.mapper.PatientMapper;
import com.buyukozkan.patienceservice.model.Patient;
import com.buyukozkan.patienceservice.repository.PatientRepository;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
public class PatientService {
    private PatientRepository patientRepository;

    public PatientService(PatientRepository patientRepository) {
        this.patientRepository = patientRepository;
    }

    public List<PatientResponseDTO> getPatients(){
        List<Patient> patients = patientRepository.findAll();

        List<PatientResponseDTO> patientResponseDTOs =
                patients.stream().map(PatientMapper::toDTO).toList();

        return patientResponseDTOs;
    }


    public PatientResponseDTO createPatient(PatientRequestDTO patientRequestDTO) {
        if (patientRepository.existsByEmail(patientRequestDTO.getEmail())) {
            throw new EmailAlreadyExistsException("Patient email already exists");
        }

        Patient newPatient = patientRepository.save(PatientMapper.toModel(patientRequestDTO));

        return PatientMapper.toDTO(newPatient);
    }
}
