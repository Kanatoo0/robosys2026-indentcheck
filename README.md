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

正常な場合は終了コード0、不正なインデントを検出した場合は終了コード1を返します。

検査結果は標準出力に表示されます。

## テスト方法

以下のコマンドでテストを実行できます。

```bash
$ bash test.bash
```

テストがすべて成功すると `OK` と表示されます。

## リポジトリの取得方法

```bash
$ git clone https://github.com/Kanatoo0/robosys2026-indentcheck.git
$ cd robosys2026-indentcheck
```

## ライセンス

このソフトウェアはBSD-3-Clauseライセンスのもとで公開しています。

## 著作権

Copyright (c) 2026 Kanato Aketagawa
