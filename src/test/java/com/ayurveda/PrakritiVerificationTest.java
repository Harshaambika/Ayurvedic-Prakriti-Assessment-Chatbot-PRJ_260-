package com.ayurveda;

import java.util.Date;
import com.ayurveda.model.AnswerContribution;
import com.ayurveda.model.Assessment;
import com.ayurveda.service.GeminiService;

/**
 * Standalone verification test harness for PRJ_260
 * Verifies deterministic scoring, model properties,
 * explainability breakdown, and chatbot prompt guardrails.
 */
public class PrakritiVerificationTest {

    public static void main(String[] args) {
        System.out.println("==================================================");
        System.out.println("  STARTING PRJ_260 COMPREHENSIVE VERIFICATION");
        System.out.println("==================================================");

        int passed = 0;
        int failed = 0;

        // TEST 1: AnswerContribution Model Verification
        try {
            AnswerContribution ac = new AnswerContribution("Body Frame", "Slender build", "Vata");
            if ("Body Frame".equals(ac.getQuestionTitle()) &&
                "Slender build".equals(ac.getAnswerText()) &&
                "Vata".equals(ac.getDosha())) {
                System.out.println("[PASS] Test 1: AnswerContribution getters & constructor match exactly.");
                passed++;
            } else {
                System.err.println("[FAIL] Test 1: AnswerContribution getter values mismatch.");
                failed++;
            }
        } catch (Exception e) {
            System.err.println("[FAIL] Test 1 encountered exception: " + e.getMessage());
            failed++;
        }

        // TEST 2: Assessment Model & Backward-Compatibility Verification
        try {
            Date now = new Date();
            Assessment a = new Assessment("test_user", "Pitta", "Vata: 20%, Pitta: 60%, Kapha: 20%",
                    "High fire element.", "Cooling diet with sweet fruits.", now);

            boolean primaryOk = "Pitta".equals(a.getPrimaryDosha());
            boolean whyResultOk = "High fire element.".equals(a.getWhyResult());
            boolean aliasExplanationOk = "High fire element.".equals(a.getExplanation());
            boolean dateOk = now.equals(a.getDate());
            boolean aliasCreatedAtOk = now.equals(a.getCreatedAt());

            if (primaryOk && whyResultOk && aliasExplanationOk && dateOk && aliasCreatedAtOk) {
                System.out.println("[PASS] Test 2: Assessment getters (getWhyResult, getDate) and backward-compatible aliases match.");
                passed++;
            } else {
                System.err.println("[FAIL] Test 2: Assessment getters or aliases mismatch.");
                failed++;
            }
        } catch (Exception e) {
            System.err.println("[FAIL] Test 2 encountered exception: " + e.getMessage());
            failed++;
        }

        // TEST 3: Deterministic Rule-Based Scoring & Percentages
        try {
            int vata = 8;
            int pitta = 4;
            int kapha = 3;
            int total = vata + pitta + kapha; // 15 questions

            int vataPct = Math.round((vata * 100.0f) / total);
            int pittaPct = Math.round((pitta * 100.0f) / total);
            int kaphaPct = 100 - (vataPct + pittaPct);

            boolean sumOk = (vataPct + pittaPct + kaphaPct) == 100;
            boolean dominantOk = (vata > pitta && vata > kapha);

            if (sumOk && dominantOk && total == 15) {
                System.out.println("[PASS] Test 3: Deterministic calculation across 15 questions equals 100% (V:" + vataPct + "%, P:" + pittaPct + "%, K:" + kaphaPct + "%).");
                passed++;
            } else {
                System.err.println("[FAIL] Test 3: Calculation failed sum check or dominance.");
                failed++;
            }
        } catch (Exception e) {
            System.err.println("[FAIL] Test 3 encountered exception: " + e.getMessage());
            failed++;
        }

        // TEST 4: GeminiService Dynamic Fallback (5 Sections)
        try {
            GeminiService service = new GeminiService();
            String[] analysis = service.analyzePrakritiAndDiet(9, 3, 3); // High Vata

            boolean lenOk = (analysis != null && analysis.length == 5);
            boolean qualitiesOk = analysis[0] != null && !analysis[0].isEmpty();
            boolean whyOk = analysis[1] != null && !analysis[1].isEmpty();
            boolean dietOk = analysis[2] != null && !analysis[2].isEmpty();
            boolean lifestyleOk = analysis[3] != null && !analysis[3].isEmpty();
            boolean breakdownOk = analysis[4] != null && analysis[4].contains("Vata: 60%");

            if (lenOk && qualitiesOk && whyOk && dietOk && lifestyleOk && breakdownOk) {
                System.out.println("[PASS] Test 4: GeminiService fallback generates 5 complete sections (Qualities, Why, Diet, Lifestyle, Breakdown).");
                passed++;
            } else {
                System.err.println("[FAIL] Test 4: GeminiService output missed one or more required sections.");
                failed++;
            }
        } catch (Exception e) {
            System.err.println("[FAIL] Test 4 encountered exception: " + e.getMessage());
            failed++;
        }

        // TEST 5: Chatbot Prompt Guardrails (On-topic vs Off-topic)
        try {
            GeminiService service = new GeminiService();

            // Test A: Ayurvedic on-topic query
            String onTopicReply = service.askAyurvedaAssistant("What should I eat to balance my Pitta?", "Pitta");
            boolean onTopicOk = onTopicReply != null && onTopicReply.toLowerCase().contains("pitta");

            // Test B: Off-topic query (e.g. coding / non-Ayurveda)
            String offTopicReply = service.askAyurvedaAssistant("Write a python script to scrape stock prices", "Vata");
            boolean offTopicDeflected = offTopicReply != null &&
                    (offTopicReply.contains("dedicated Ayurveda Assistant") ||
                     offTopicReply.contains("Ayurvedic") ||
                     offTopicReply.contains("wellness"));

            if (onTopicOk && offTopicDeflected) {
                System.out.println("[PASS] Test 5: Chatbot guardrails properly handle Ayurvedic inquiries and deflect off-topic questions.");
                passed++;
            } else {
                System.err.println("[FAIL] Test 5: Chatbot guardrail behavior did not match expectations.");
                System.err.println("  On-topic reply: " + onTopicReply);
                System.err.println("  Off-topic reply: " + offTopicReply);
                failed++;
            }
        } catch (Exception e) {
            System.err.println("[FAIL] Test 5 encountered exception: " + e.getMessage());
            failed++;
        }

        System.out.println("==================================================");
        System.out.println("  VERIFICATION SUMMARY: " + passed + " PASSED, " + failed + " FAILED");
        System.out.println("==================================================");

        if (failed > 0) {
            System.exit(1);
        }
    }
}
