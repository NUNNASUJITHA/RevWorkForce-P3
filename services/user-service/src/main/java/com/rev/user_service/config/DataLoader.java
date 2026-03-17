package com.rev.user_service.config;

import com.rev.user_service.entity.User;
import com.rev.user_service.entity.Role;
import com.rev.user_service.repository.UserRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.boot.CommandLineRunner;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.stereotype.Component;
import java.time.LocalDate;

@Component
@RequiredArgsConstructor
public class DataLoader implements CommandLineRunner {

    private final UserRepository userRepository;
    private final PasswordEncoder passwordEncoder;

    @Override
    public void run(String... args) throws Exception {
        if (userRepository.count() == 0) {

            // Karthik Nalla - ADMIN
            User karthik = new User();
            karthik.setEmployeeId("EMP001");
            karthik.setEmail("karthik@revworkforce.com");
            karthik.setFirstName("Karthik");
            karthik.setLastName("Nalla");
            karthik.setPassword(passwordEncoder.encode("admin123"));
            karthik.setPhone("9876543210");
            karthik.setDepartment("HR");
            karthik.setDesignation("Admin");
            karthik.setDepartmentId(1L);
            karthik.setDesignationId(1L);
            karthik.setRole(Role.ADMIN);
            karthik.setActive(true);
            karthik.setJoiningDate(LocalDate.now());
            userRepository.save(karthik);

            // Chaithanya Palamani - MANAGER
            User chaithanya = new User();
            chaithanya.setEmployeeId("EMP002");
            chaithanya.setEmail("chaithanya@revworkforce.com");
            chaithanya.setFirstName("Chaithanya");
            chaithanya.setLastName("Palamani");
            chaithanya.setPassword(passwordEncoder.encode("admin123"));
            chaithanya.setPhone("9876543211");
            chaithanya.setDepartment("HR");
            chaithanya.setDesignation("Manager");
            chaithanya.setDepartmentId(1L);
            chaithanya.setDesignationId(1L);
            chaithanya.setRole(Role.MANAGER);
            chaithanya.setActive(true);
            chaithanya.setJoiningDate(LocalDate.now());
            userRepository.save(chaithanya);

            // Sujitha Nunna - EMPLOYEE
            User sujitha = new User();
            sujitha.setEmployeeId("EMP003");
            sujitha.setEmail("sujitha@revworkforce.com");
            sujitha.setFirstName("Sujitha");
            sujitha.setLastName("Nunna");
            sujitha.setPassword(passwordEncoder.encode("admin123"));
            sujitha.setPhone("9876543212");
            sujitha.setDepartment("HR");
            sujitha.setDesignation("Software Engineer");
            sujitha.setDepartmentId(1L);
            sujitha.setDesignationId(2L);
            sujitha.setManagerId(2L); // Managed by Chaithanya (Id may vary, but seeding usually starts at 1)
            sujitha.setRole(Role.EMPLOYEE);
            sujitha.setActive(true);
            sujitha.setJoiningDate(LocalDate.now());
            userRepository.save(sujitha);
        } else {
            // Ensure live DB data is updated if already seeded
            userRepository.findByEmail("karthik@revworkforce.com").ifPresent(k -> {
                if (!"Admin".equals(k.getDesignation())) {
                    k.setDesignation("Admin");
                    k.setRole(Role.ADMIN);
                    userRepository.save(k);
                }
            });

            // Ensure EMP003 is updated to Sujitha Nunna if it exists
            userRepository.findByEmployeeId("EMP003").ifPresent(user -> {
                if (!"Sujitha".equals(user.getFirstName()) || !"sujitha@revworkforce.com".equalsIgnoreCase(user.getEmail())) {
                    user.setFirstName("Sujitha");
                    user.setLastName("Nunna");
                    user.setEmail("sujitha@revworkforce.com");
                    userRepository.save(user);
                }
            });
        }
    }
}
