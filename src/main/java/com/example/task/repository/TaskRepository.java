package com.example.task.repository;

import java.util.List;
import java.util.Optional;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.domain.Sort;

import com.example.task.model.Task;

public interface TaskRepository extends JpaRepository<Task, Long> {
    
    List<Task> findByCompleted(boolean completed);
    
    List<Task> findByOwnerId(String ownerId);
    
    List<Task> findByOwnerIdAndCompleted(String ownerId, boolean completed);

    List<Task> findByOwnerId(String ownerId, Sort sort);

    List<Task> findByOwnerIdAndCompleted(String ownerId, boolean completed, Sort sort);
    
    Optional<Task> findByIdAndOwnerId(Long id, String ownerId);

}
