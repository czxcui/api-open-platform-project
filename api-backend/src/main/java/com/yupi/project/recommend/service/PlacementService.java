package com.yupi.project.recommend.service;

import com.yupi.project.recommend.model.dto.PlacementItem;

import java.util.List;

public interface PlacementService {
    List<PlacementItem> placementsForUser(Long userId, int eachTopK);
}