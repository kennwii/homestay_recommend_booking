package com.homestay3.homestaybackend.service;

import com.fasterxml.jackson.annotation.JsonIgnoreProperties;
import com.fasterxml.jackson.annotation.JsonProperty;
import com.fasterxml.jackson.databind.ObjectMapper;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.stereotype.Service;
import org.springframework.web.client.RestClientException;
import org.springframework.web.client.RestTemplate;

import java.util.Collections;
import java.util.List;
import java.util.Map;

/**
 * Python CF 协同过滤推荐服务 HTTP 客户端
 *
 * 通过 RestTemplate 调用 Python Flask 推荐服务，
 * 获取基于物品协同过滤的个性化推荐结果。
 */
@Slf4j
@Service
public class PythonCfClient {

    private final RestTemplate restTemplate;
    private final ObjectMapper objectMapper;

    @Value("${python.cf.service.url:http://localhost:5000}")
    private String serviceUrl;

    @Value("${python.cf.service.enabled:true}")
    private boolean enabled;

    @Value("${python.cf.service.timeout-seconds:10}")
    private int timeoutSeconds;

    public PythonCfClient(RestTemplate restTemplate, ObjectMapper objectMapper) {
        this.restTemplate = restTemplate;
        this.objectMapper = objectMapper;
    }

    /**
     * 获取 CF 个性化推荐
     *
     * @param userId 用户 ID
     * @param topN   推荐数量
     * @return 推荐结果列表，服务不可用时返回空列表
     */
    public CfRecommendationResponse getRecommendations(Long userId, int topN) {
        if (!enabled) {
            log.debug("Python CF service is disabled");
            return CfRecommendationResponse.empty();
        }

        String url = serviceUrl + "/recommend?user_id=" + userId + "&top_n=" + topN;
        log.debug("Calling Python CF: {}", url);

        try {
            @SuppressWarnings("unchecked")
            Map<String, Object> raw = restTemplate.getForObject(url, Map.class);

            if (raw == null) {
                log.warn("Python CF returned null for user {}", userId);
                return CfRecommendationResponse.empty();
            }

            // Convert raw map to typed response
            CfRecommendationResponse response = objectMapper.convertValue(raw, CfRecommendationResponse.class);
            log.info("Python CF returned {} recommendations for user {} ({}ms)",
                    response.getTotal(), userId, response.getElapsedMs());
            return response;

        } catch (RestClientException e) {
            log.error("Python CF service unreachable: {}", e.getMessage());
            return CfRecommendationResponse.empty();
        } catch (Exception e) {
            log.error("Error parsing Python CF response: {}", e.getMessage(), e);
            return CfRecommendationResponse.empty();
        }
    }

    /**
     * 获取热门推荐（基线方法，来自 Python CF 服务）
     */
    public CfRecommendationResponse getPopular(int topN) {
        if (!enabled) {
            return CfRecommendationResponse.empty();
        }

        String url = serviceUrl + "/popular?top_n=" + topN;
        log.debug("Calling Python CF popular: {}", url);

        try {
            @SuppressWarnings("unchecked")
            Map<String, Object> raw = restTemplate.getForObject(url, Map.class);
            if (raw == null) {
                return CfRecommendationResponse.empty();
            }
            return objectMapper.convertValue(raw, CfRecommendationResponse.class);
        } catch (Exception e) {
            log.error("Error calling Python CF popular: {}", e.getMessage());
            return CfRecommendationResponse.empty();
        }
    }

    /**
     * 获取相似房源
     */
    public CfRecommendationResponse getSimilar(Long homestayId, int topN) {
        if (!enabled) {
            return CfRecommendationResponse.empty();
        }

        String url = serviceUrl + "/similar/" + homestayId + "?top_n=" + topN;
        log.debug("Calling Python CF similar: {}", url);

        try {
            @SuppressWarnings("unchecked")
            Map<String, Object> raw = restTemplate.getForObject(url, Map.class);
            if (raw == null) {
                return CfRecommendationResponse.empty();
            }
            return objectMapper.convertValue(raw, CfRecommendationResponse.empty().getClass());
        } catch (Exception e) {
            log.error("Error calling Python CF similar: {}", e.getMessage());
            return CfRecommendationResponse.empty();
        }
    }

    /**
     * 获取评估指标
     */
    public CfEvaluateResponse getEvaluation() {
        if (!enabled) {
            return CfEvaluateResponse.empty();
        }

        String url = serviceUrl + "/evaluate";
        try {
            @SuppressWarnings("unchecked")
            Map<String, Object> raw = restTemplate.getForObject(url, Map.class);
            if (raw == null) {
                return CfEvaluateResponse.empty();
            }
            return objectMapper.convertValue(raw, CfEvaluateResponse.class);
        } catch (Exception e) {
            log.error("Error calling Python CF evaluate: {}", e.getMessage());
            return CfEvaluateResponse.empty();
        }
    }

    /**
     * 检查 Python CF 服务是否可用
     */
    public boolean isAvailable() {
        if (!enabled) return false;
        try {
            String url = serviceUrl + "/health";
            @SuppressWarnings("unchecked")
            Map<String, Object> health = restTemplate.getForObject(url, Map.class);
            return health != null && "ok".equals(health.get("status"));
        } catch (Exception e) {
            log.debug("Python CF health check failed: {}", e.getMessage());
            return false;
        }
    }

    // ── DTO ────────────────────────────────────────────────

    @Data
    @Builder
    @NoArgsConstructor
    @AllArgsConstructor
    @JsonIgnoreProperties(ignoreUnknown = true)
    public static class CfRecommendationResponse {
        @JsonProperty("user_id")
        private Long userId;
        @JsonProperty("top_n")
        private int topN;
        private int total;
        @JsonProperty("elapsed_ms")
        private double elapsedMs;
        private String method;
        private List<CfRecommendationItem> recommendations;

        public static CfRecommendationResponse empty() {
            return CfRecommendationResponse.builder()
                    .total(0)
                    .recommendations(Collections.emptyList())
                    .build();
        }
    }

    @Data
    @Builder
    @NoArgsConstructor
    @AllArgsConstructor
    @JsonIgnoreProperties(ignoreUnknown = true)
    public static class CfRecommendationItem {
        @JsonProperty("homestay_id")
        private Long homestayId;
        private String title;
        private String type;
        private double price;
        private String city;
        private double score;
        private String reason;
    }

    @Data
    @Builder
    @NoArgsConstructor
    @AllArgsConstructor
    @JsonIgnoreProperties(ignoreUnknown = true)
    public static class CfEvaluateResponse {
        private CfCoverageData coverage;
        private CfColdStartData cold_start;

        @Data
        @JsonIgnoreProperties(ignoreUnknown = true)
        public static class CfCoverageData {
            private double coverage;
            @JsonProperty("coverage_rate")
            private String coverageRate;
            @JsonProperty("unique_items_recommended")
            private int uniqueItemsRecommended;
            @JsonProperty("total_items")
            private int totalItems;
            @JsonProperty("total_users")
            private int totalUsers;
        }

        @Data
        @JsonIgnoreProperties(ignoreUnknown = true)
        public static class CfColdStartData {
            @JsonProperty("cold_start_works")
            private boolean coldStartWorks;
            @JsonProperty("recommendations_count")
            private int recommendationsCount;
        }

        public static CfEvaluateResponse empty() {
            return CfEvaluateResponse.builder().build();
        }
    }
}
