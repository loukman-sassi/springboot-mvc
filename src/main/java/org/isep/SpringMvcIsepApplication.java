package org.isep;

import org.isep.dao.TeamRepository;
import org.isep.entities.Team;
import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;
import org.springframework.context.ApplicationContext;

@SpringBootApplication
public class SpringMvcIsepApplication {

	public static void main(String[] args) {
		ApplicationContext ctx = SpringApplication.run(SpringMvcIsepApplication.class, args);
		TeamRepository teamDao = ctx.getBean(TeamRepository.class);
		
		teamDao.save(new Team("PSG", new Float(45000)));
		teamDao.save(new Team("OM", new Float(60000)));
		teamDao.save(new Team("OL", new Float(40000)));
		
		teamDao.findAll().forEach(t->System.out.println(t.getName()));
	}

}
