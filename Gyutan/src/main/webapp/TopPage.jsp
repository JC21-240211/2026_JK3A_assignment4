
<%@ page contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" %>

<!DOCTYPE html>
<html lang="ja">
<head>
    <meta charset="UTF-8">
    <title>牛たん 仙台屋</title>
    <link rel="stylesheet" href="css/style.css">
</head>

<body>

    <header>
        <h1>牛たん 仙台屋</h1>
    </header>

    <main>

        <section class="welcome">
            <h2>牛たん 仙台屋へようこそ</h2>
            <p>仙台名物、こだわりの牛たんをご堪能ください。</p>
        </section>

        <section class="search">
            <h2>お問い合わせ</h2>

            <p>お店について知りたいことを入力してください。</p>

            <form action="SearchServlet" method="post">
                <input type="text" name="query"
                       placeholder="営業時間を教えて">
                <button type="submit">検索</button>
            </form>

            <p class="hint">営業時間・メニュー・通販など</p>
        </section>
    </main>


</body>
</html>
