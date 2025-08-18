# README

Docker + Compose 環境で Ruby on Rails の開発を行う際のテンプレート

## 要求
Docker および Docker Compose が動作する環境
ほとんどの場合 Dokcer Desktop をインストールするのが簡単です

## 考え方

最初に以下のファイルを用意します

- Dockerfile
- docker-compose.yml
- Gemfile
- Gemfile.lock

`Dockerfile` および `docker-compose.yml` はこのリポジトリと同じ状態で使用できます

`Gemfile` には以下だけ記述します

```
source "https://rubygems.org"
gem "rails", "~> 8.0.2", ">= 8.0.2.1"
```

`Gemfile.lock` は空で構いません（ビルド時にエラーにならないように追加だけしています）

この状態で `docker compose run --rm app rails new .` を実行すると、ローカル環境を介することなく仮想環境で Rails が初期化されます

## 注意点

`Gemfile` などを書き換えるため、コマンド実行後は一度 `docker compose build --no-cache` をかけておいてください