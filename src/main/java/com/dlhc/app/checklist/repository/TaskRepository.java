package com.dlhc.app.checklist.repository;

import com.dlhc.app.checklist.models.Task;
import org.springframework.data.jpa.repository.JpaRepository;

public interface TaskRepository extends JpaRepository<Task, Long> {
}
