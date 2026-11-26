
<%@ page contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" %>

<!DOCTYPE html>
<html lang="ja">
<head>
    <meta charset="UTF-8">
    <title>通販 | 牛たん 仙台屋</title>
    <link rel="stylesheet" href="css/style.css">
</head>

<body>

    <header>
        <h1>牛たん 仙台屋</h1>
    </header>

    <main>

        <h2 class="page-title">通販商品</h2>

        <section class="welcome">
            <p>仙台の味をご自宅でもお楽しみください。</p>
        </section>

        <section class="content">

            <div class="product">
                <h3>厚切り牛たん 塩味（300g）</h3>
                <p>厚切りに仕上げた定番の牛たんです。</p>
                <p class="price">3,000円</p>
            </div>

            <div class="product">
                <h3>牛たん 味噌味（200g）</h3>
                <p>特製味噌でじっくり漬け込みました。</p>
                <p class="price">2,500円</p>
            </div>

            <div class="product">
                <h3>牛たんシチュー（250g）</h3>
                <p>牛たんを柔らかく煮込んだシチューです。</p>
                <p class="price">1,200円</p>
            </div>

            <div class="product">
                <h3>牛たんジャーキー（50g）</h3>
                <p>おつまみにおすすめの商品です。</p>
                <p class="price">650円</p>
            </div>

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
