# indentcheck

## 概要

indentcheckは、Pythonのソースコードのインデントを検査するコマンドです。

標準入力からソースコードを読み込み、以下の問題を検出します。

- タブ文字によるインデント
- インデントが4の倍数ではない場合

## 使用方法

標準入力からPythonのソースコードを渡して実行します。

```bash
$ ./indentcheck < sample.py
```

または、

```bash
$ cat sample.py | ./indentcheck
```

## 出力と終了コード

インデントに問題がない場合は、何も表示せず終了コード0を返します。

不正なインデントを検出した場合は、以下のように動作します。

- 標準出力：問題がある行番号を表示
- 標準エラー：問題の内容を日本語で表示
- 終了コード：1

このように標準出力と標準エラーを分けることで、行番号をほかのコマンドに渡して利用できます。

## テスト方法

以下のコマンドでテストを実行できます。

```bash
$ bash test.bash
```

テストがすべて成功すると `OK` と表示されます。

## 動作環境

- Ubuntu 24.04
- Python 3
- Bash

## リポジトリの取得方法

```bash
$ git clone https://github.com/Kanatoo0/robosys2026-indentcheck.git
$ cd robosys2026-indentcheck
```

## ライセンス

このソフトウェアはBSD-3-Clauseライセンスのもとで公開しています。

## 著作権

Copyright (c) 2026 Kanato Aketagawa
