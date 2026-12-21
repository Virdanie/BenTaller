package com.bentaller.repository;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import com.bentaller.model.Manual;

@Repository
public interface ManualRepository extends JpaRepository<Manual, Integer> {

}
