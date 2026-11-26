
<%@ page contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" %>

<!DOCTYPE html>
<html lang="ja">
<head>
    <meta charset="UTF-8">
    <title>メニュー | 牛たん 仙台屋</title>
    <link rel="stylesheet" href="css/style.css">
</head>

<body>

    <header>
        <h1>牛たん 仙台屋</h1>
    </header>

    <main>

        <h2 class="page-title">お食事メニュー</h2>

        <section class="content">

            <h2 class="menu-title">定食</h2>

            <table class="menu-table">
                <tr>
                    <td>牛たん定食（4枚）</td>
                    <td>1,800円</td>
                </tr>
                <tr>
                    <td>牛たん定食（6枚）</td>
                    <td>2,400円</td>
                </tr>
                <tr>
                    <td>厚切り牛たん定食</td>
                    <td>2,800円</td>
                </tr>
            </table>

            <h2 class="menu-title">単品</h2>

            <table class="menu-table">
                <tr>
                    <td>牛たん焼き</td>
                    <td>1,400円</td>
                </tr>
                <tr>
                    <td>牛たんシチュー</td>
                    <td>980円</td>
                </tr>
                <tr>
                    <td>テールスープ</td>
                    <td>400円</td>
                </tr>
            </table>

            <h2 class="menu-title">ドリンク</h2>

            <table class="menu-table">
                <tr>
                    <td>生ビール</td>
                    <td>600円</td>
                </tr>
                <tr>
                    <td>ハイボール</td>
                    <td>500円</td>
                </tr>
                <tr>
                    <td>ウーロン茶</td>
                    <td>300円</td>
                </tr>
            </table>

            <p class="hint">※価格はすべて税込です。</p>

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
