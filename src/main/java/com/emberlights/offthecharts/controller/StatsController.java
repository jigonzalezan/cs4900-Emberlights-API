package com.emberlights.offthecharts.controller;

import com.emberlights.offthecharts.dto.StatsDto;
import com.emberlights.offthecharts.service.StatsService;
import lombok.RequiredArgsConstructor;
import org.springframework.http.HttpStatus;
import org.springframework.http.MediaType;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

@RequiredArgsConstructor
@RestController
@RequestMapping(path = "statistics", produces = MediaType.APPLICATION_JSON_VALUE)
public class StatsController {

  private final StatsService statsService;

  @GetMapping
  ResponseEntity<StatsDto> getTotalStats() {
    return new ResponseEntity<>(statsService.getStats(), HttpStatus.OK);
  }
}
