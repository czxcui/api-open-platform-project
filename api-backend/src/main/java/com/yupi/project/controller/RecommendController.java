package com.yupi.project.controller;

import com.yupi.project.recommend.model.dto.PlacementItem;
import com.yupi.project.recommend.model.dto.RecommendItem;
import com.yupi.project.recommend.service.PlacementService;
import com.yupi.project.recommend.service.RecommendService;
import lombok.RequiredArgsConstructor;
import org.springframework.web.bind.annotation.*;

import java.util.List;
import java.util.Map;

@RestController
@RequestMapping("/reco")
@RequiredArgsConstructor
public class RecommendController {

    private final RecommendService recommendService;
    private final PlacementService placementService;

    /** 个性化推荐 */
    @GetMapping("/list")
    public List<RecommendItem> list(@RequestParam Long userId,
                                    @RequestParam(defaultValue = "10") int topK) {
        return recommendService.recommendForUser(userId, topK);
    }

    /** 智能运营位（趋势/飙升/新品） */
    @GetMapping("/placements")
    public List<PlacementItem> placements(@RequestParam Long userId,
                                          @RequestParam(defaultValue = "5") int eachTopK) {
        return placementService.placementsForUser(userId, eachTopK);
    }

    /** 手动重建（也有定时构建） */
    @PostMapping("/rebuild")
    public String rebuild() {
        recommendService.rebuildModels();
        return "ok";
    }

    /** 收藏/取消收藏 */
    @PostMapping("/favorite/toggle")
    public String toggleFavorite(@RequestBody Map<String,Object> body){
        Long userId = Long.valueOf(body.get("userId").toString());
        Long interfaceId = Long.valueOf(body.get("interfaceId").toString());
        boolean enable = Boolean.parseBoolean(body.get("enable").toString());
        recommendService.favorite(userId, interfaceId, enable);
        return "ok";
    }
}