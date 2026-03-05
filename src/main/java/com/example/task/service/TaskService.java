package com.example.task.service;

import java.util.List;

import org.springframework.data.domain.Sort;
import org.springframework.stereotype.Service;

import com.example.task.dto.TaskRequestDTO;
import com.example.task.dto.TaskResponseDTO;
import com.example.task.exception.ResourceNotFoundException;
import com.example.task.mapper.TaskMapper;
import com.example.task.model.Task;
import com.example.task.repository.TaskRepository;

@Service
public class TaskService {

    private final TaskRepository repository;
    private final TaskMapper taskMapper;
    
    
    public TaskService(TaskRepository repository, TaskMapper taskMapper) {
        this.repository = repository;
        this.taskMapper = taskMapper;
    }
    
    
    public TaskResponseDTO create(TaskRequestDTO dto, String ownerId) {
        Task task = taskMapper.toEntity(dto);
        task.setOwnerId(ownerId);
        return taskMapper.toResponse(repository.save(task));
    }
    
    public List<TaskResponseDTO> findAll(Boolean completed, String ownerId){
        Sort createdAtAsc = Sort.by(Sort.Direction.ASC, "createdAt");

        if(completed != null) {
            return repository.findByOwnerIdAndCompleted(ownerId, completed, createdAtAsc).stream().map(task -> taskMapper.toResponse(task)).toList();
        }  
            return repository.findByOwnerId(ownerId, createdAtAsc).stream().map(task -> taskMapper.toResponse(task)).toList();
        
    }
    
    public TaskResponseDTO findById(Long id, String ownerId) {
        return taskMapper.toResponse(repository.findByIdAndOwnerId(id, ownerId).orElseThrow(() -> new ResourceNotFoundException("Task " + id +  " not found"))); 
    }
    
    public TaskResponseDTO update(Long id, TaskRequestDTO dto, String ownerId) {
        Task task = repository.findByIdAndOwnerId(id, ownerId).orElseThrow(() -> new ResourceNotFoundException("Task " + id +  " not found")); 
        
        taskMapper.updateEntityFromDto(dto, task);

        return taskMapper.toResponse(repository.save(task));
    }
    
    public TaskResponseDTO toggleComplete(Long id, String ownerId) {
        Task task = repository.findByIdAndOwnerId(id, ownerId).orElseThrow(() -> new ResourceNotFoundException("Task " + id +  " not found"));
        task.setCompleted(!task.isCompleted());

        return taskMapper.toResponse(repository.save(task));
    }
    
    
    
    public void delete(Long id, String ownerId) {
        Task task = repository.findByIdAndOwnerId(id, ownerId).orElseThrow(() -> new ResourceNotFoundException("Task " + id +  " not found"));
        repository.delete(task);
    }
}
