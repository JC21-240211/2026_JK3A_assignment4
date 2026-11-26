
<%@ page contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" %>

<!DOCTYPE html>
<html lang="ja">
<head>
    <meta charset="UTF-8">
    <title>店舗紹介 | 牛たん 仙台屋</title>
    <link rel="stylesheet" href="css/style.css">
</head>

<body>

    <header>
        <h1>牛たん 仙台屋</h1>
    </header>

    <main>

        <h2 class="page-title">店舗紹介</h2>

        <section class="content">
            <h2>牛たん 仙台屋について</h2>

            <p>
                当店では、仙台名物の牛たんを炭火で
                丁寧に焼き上げ、ご提供しています。
            </p>

            <h2>店舗情報</h2>

            <table class="info-table">
                <tr>
                    <th>店名</th>
                    <td>牛たん 仙台屋</td>
                </tr>
                <tr>
                    <th>住所</th>
                    <td>宮城県仙台市青葉区中央</td>
                </tr>
                <tr>
                    <th>営業時間</th>
                    <td>11:00～21:00</td>
                </tr>
                <tr>
                    <th>定休日</th>
                    <td>水曜日</td>
                </tr>
                <tr>
                    <th>アクセス</th>
                    <td>JR仙台駅から徒歩圏内</td>
                </tr>
            </table>

            <h2>アクセス</h2>

            <iframe
                src="https://maps.google.com/maps?q=仙台駅&output=embed"
                class="store-map"
                title="仙台駅周辺の地図"
                loading="lazy">
            </iframe>

        </section>

        <section class="search">
            <h2>お問い合わせ</h2>

            <p>お店について知りたいことを入力してください。</p>

            <form action="SearchServlet" method="post">
                <input type="text" name="query"
                       placeholder="お問い合わせ内容">
                <button type="submit">検索</button>
            </form>
        </section>

    </main>


</body>
</html>
