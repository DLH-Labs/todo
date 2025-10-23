package com.dlhc.app.checklist.repository;

import com.dlhc.app.checklist.models.Task;
import org.assertj.core.api.Assertions;
import org.junit.jupiter.api.MethodOrderer;
import org.junit.jupiter.api.Order;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.TestMethodOrder;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.jdbc.EmbeddedDatabaseConnection;
import org.springframework.boot.test.autoconfigure.jdbc.AutoConfigureTestDatabase;
import org.springframework.boot.test.autoconfigure.orm.jpa.DataJpaTest;
import org.springframework.test.annotation.Rollback;

import java.util.List;

@DataJpaTest
@TestMethodOrder(MethodOrderer.OrderAnnotation.class)
@AutoConfigureTestDatabase(connection = EmbeddedDatabaseConnection.H2)
public class TaskRepositoryTest {
    @Autowired
    private TaskRepository repository;

    //Junit test to save task
    @Test
    @Order(1)
    @Rollback(value = false)
    public void saveTaskTest(){
        Task task = Task.builder()
                .title("testing")
                .completed(false)
                .build();
        repository.save(task);
        Assertions.assertThat(task.getId()).isGreaterThan(0);
    }

    @Test
    @Order(2)
    @Rollback(value = false)
    public void getTaskTest(){
        Task task = repository.findById(1L).get();
        Assertions.assertThat(task.getId()).isEqualTo(1);
    }
    @Test
    @Order(3)
    @Rollback(value = false)
    public void getListOfTaskTest(){
        List<Task> tasks = repository.findAll();
        Assertions.assertThat(tasks.size()).isGreaterThan(0);
    }

    @Test
    @Order(4)
    @Rollback(value = false)
    public void updateTaskTest(){
        Task task = repository.findById(1L).get();
        task.setTitle("updatedtesting");
        Task taskUpdated = repository.save(task);
        Assertions.assertThat(taskUpdated.getTitle()).isEqualTo("updatedtesting");
    }
}
