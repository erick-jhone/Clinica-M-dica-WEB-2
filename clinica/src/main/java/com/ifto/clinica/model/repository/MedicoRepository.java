package com.ifto.clinica.model.repository;

import com.ifto.clinica.model.entity.Medico;
import com.ifto.clinica.model.entity.Paciente;
import org.springframework.data.jpa.repository.JpaRepository;

public interface MedicoRepository extends JpaRepository<Medico, Long> {}
