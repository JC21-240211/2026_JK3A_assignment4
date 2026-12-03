
package api;

import java.io.IOException;
import java.net.InetSocketAddress;
import java.net.ProxySelector;
import java.net.URI;
import java.net.http.HttpClient;
import java.net.http.HttpRequest;
import java.net.http.HttpResponse;
import java.time.Duration;
import java.util.List;
import java.util.Map;

import com.google.gson.Gson;
import com.google.gson.JsonElement;
import com.google.gson.JsonObject;
import com.google.gson.JsonParser;

public class GeminiClient {

    public static String classify(String query)
            throws IOException, InterruptedException {

        // APIキーを環境変数から取得
        String apiKey = System.getenv("GEMINI_API_KEY");

        if (apiKey == null || apiKey.isBlank()) {
            throw new IOException("APIキーが未設定です");
        }

        // APIの接続先
        String url = "https://generativelanguage.googleapis.com"
                + "/v1beta/models/gemini-3.5-flash-lite:generateContent";

        // AIへの指示
        String prompt = """
                あなたは牛タン専門店の案内システムです。
                問い合わせ内容を以下の4種類に分類してください。

                概略：営業時間、定休日、住所、店舗情報
                メニュー：料理、定食、飲み物、店内での飲食、お腹が空いている
                通販：取り寄せ、配送、お土産、通販商品
                その他：上記に該当しない内容

                必ず「概略」「メニュー」「通販」「その他」の
                いずれか1つだけを回答してください。
                """;

        // 送信するJSONを作成
        Gson gson = new Gson();

        String json = gson.toJson(Map.of(
            "systemInstruction", Map.of(
                "parts", List.of(Map.of("text", prompt))
            ),
            "contents", List.of(Map.of(
                "parts", List.of(Map.of("text", query))
            ))
        ));

        // HTTPリクエストを作成
        HttpRequest request = HttpRequest.newBuilder()
                .uri(URI.create(url))
                .timeout(Duration.ofSeconds(30))
                .header("Content-Type", "application/json")
                .header("x-goog-api-key", apiKey)
                .POST(HttpRequest.BodyPublishers.ofString(json))
                .build();

        // HTTPクライアントを作成
        // 学校のプロキシサーバーを経由する
        HttpClient client = HttpClient.newBuilder()
                .proxy(ProxySelector.of(
                        new InetSocketAddress("172.17.0.2", 80)))
                .version(HttpClient.Version.HTTP_1_1)
                .connectTimeout(Duration.ofSeconds(10))
                .build();

        // APIへリクエストを送信
        HttpResponse<String> response = client.send(
                request,
                HttpResponse.BodyHandlers.ofString());

        // 通信結果をコンソールに表示
        System.out.println("HTTPステータス: " + response.statusCode());

        // 通信エラーの確認
        if (response.statusCode() != 200) {
            System.out.println(response.body());

            throw new IOException(
                    "APIエラー: " + response.statusCode());
        }

        // JSON形式の回答を解析
        JsonObject result = JsonParser
                .parseString(response.body())
                .getAsJsonObject();

        if (!result.has("candidates")
                || result.getAsJsonArray("candidates").isEmpty()) {
            return "その他";
        }

        JsonObject candidate = result
                .getAsJsonArray("candidates")
                .get(0).getAsJsonObject();

        if (!candidate.has("content")) {
            return "その他";
        }

        for (JsonElement element : candidate
                .getAsJsonObject("content")
                .getAsJsonArray("parts")) {

            JsonObject part = element.getAsJsonObject();

            // AIの思考部分を除外
            if (part.has("thought")
                    && part.get("thought").getAsBoolean()) {
                continue;
            }

            // AIの回答を取得
            if (part.has("text")) {
                String answer = part.get("text")
                        .getAsString().trim();

                System.out.println("AIの回答: " + answer);

                return answer;
            }
        }

        return "その他";
    }
}
