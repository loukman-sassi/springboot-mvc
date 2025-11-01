package org.isep.entities;

import java.io.Serializable;

import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.GeneratedValue;
import jakarta.persistence.GenerationType;
import jakarta.persistence.Id;

@Entity
public class Team implements Serializable{

	@Id 
	@GeneratedValue(strategy = GenerationType.IDENTITY)
	private Long idTeam;
	
	@Column(length=100)
	private String name;
	
	private Float budget;
	
	// Default Spring boot constructor
	public Team() {};
	
	public Team(String name, Float budget) {
		this.name = name;
		this.budget = budget;
	}
	
	public Long getIdTeam() {
		return idTeam;
	}
	
	public void setIdTeam(Long idTeam) {
		this.idTeam = idTeam;
	}
	
	public String getName() {
		return name;
	}
	
	public void setName(String name) {
		this.name = name;
	}
	
	public Float getBudget() {
		return budget;
	}
	
	public void setBudget(Float budget) {
		this.budget = budget;
	}
}
