# summer01 - 今風 OpenGL の使い方（第４回 図形の描画）サンプルプログラム

## 1. 概要

このプログラムは、**頂点バッファオブジェクト (VBO: Vertex Buffer Object)** と **GLSL シェーダ** を用いて、GPU 上に頂点データを確保・転送し、折れ線図形（`GL_LINE_LOOP`）を描画する基本的な手順を学ぶための、学生向けのサンプルプログラムです。本プログラムは、以下のブログ記事の解説に沿って学習を進めるための雛形として提供されています。

- [第４回 図形の描画](https://tokoik.github.io/blog/glsl/2009/08/28/glsl.html)

従来の `glBegin()` / `glEnd()` による即時モード描画を使わず、VBO (`glGenBuffers`, `glBindBuffer`, `glBufferData`, `glMapBuffer`) と `glVertexAttribPointer` を用いて頂点情報を GPU に送り、`glDrawArrays` で描画します。

## 2. ビルド方法

このプログラムは [CMake](https://cmake.org/) を用いてビルド環境を整備します。各OSとも、ソースコードが置かれているディレクトリにターミナル（またはコマンドプロンプト）で移動してから、以下の手順を実行してください。なお、プログラムをビルドするためのバイナリディレクトリは、バージョン管理ファイル（.gitignore）の設定に合わせて **build** という名前にします。

### 2.1 Windows (Visual Studio 2022 の場合)

1. コマンドプロンプトまたは PowerShell を開き、このプロジェクトのディレクトリに移動します。
2. 以下のコマンドを実行してビルドディレクトリを作成し、CMake で構成を行います。

   ```bat
   mkdir build
   cd build
   cmake .. -G "Visual Studio 17 2022"
   ```

3. 生成された build フォルダ内の summer01.sln を Visual Studio で開きます。
4. ソリューションエクスプローラーで **summer01** プロジェクトを右クリックし、「スタートアップ プロジェクトに設定」を選択します。
5. 「ローカル Windows デバッガー」をクリックするか、F5 キーを押してビルドおよび実行します。

### 2.2 macOS (Xcode の場合)

1. ターミナルを開き、このプロジェクトのディレクトリに移動します。
2. 以下のコマンドを実行してビルドディレクトリを作成し、Xcode 用のプロジェクトを生成します。

   ```sh
   mkdir build
   cd build
   cmake .. -G Xcode
   ```

3. 生成された build/summer01.xcodeproj を Xcode で開きます。
4. 左上のスキーム選択（再生ボタンの横）が **summer01** になっていることを確認します。
5. 「Run」ボタン（再生ボタン）をクリックするか、Command + R を押してビルドおよび実行します。

### 2.3 Ubuntu Linux

1. ターミナルを開き、このプロジェクトのディレクトリに移動します。
2. 必要なパッケージ（freeglut3-dev など）がインストールされていることを確認し、以下のコマンドでビルドします。

   ```sh
   mkdir build
   cd build
   cmake ..
   make
   ```

## 3. 使い方

### 3.1 プログラムの起動方法

- **Windows**: `build\Debug\summer01.exe`
- **macOS**: `open build/Debug/summer01.app` または Xcode 上で Run
- **Ubuntu Linux**: `cd build && ./summer01`

### 3.2 操作方法

- 画面に赤い正方形の枠線（`GL_LINE_LOOP`）が表示されます。

## 4. 解説

### 4.1 頂点バッファオブジェクト (VBO) へのデータ転送

```cpp
/* 頂点バッファオブジェクトの作成とメモリ領域の確保 */
glGenBuffers(1, &buffer);
glBindBuffer(GL_ARRAY_BUFFER, buffer);
glBufferData(GL_ARRAY_BUFFER, sizeof (Position) * 4, NULL, GL_STATIC_DRAW);

/* メモリ空間にマップして頂点位置を直接書き込む */
position = (Position *)glMapBuffer(GL_ARRAY_BUFFER, GL_WRITE_ONLY);
position[0][0] =  0.9f; position[0][1] =  0.9f;
position[1][0] = -0.9f; position[1][1] =  0.9f;
position[2][0] = -0.9f; position[2][1] = -0.9f;
position[3][0] =  0.9f; position[3][1] = -0.9f;
glUnmapBuffer(GL_ARRAY_BUFFER);
glBindBuffer(GL_ARRAY_BUFFER, 0);
```

### 4.2 図形の描画

```cpp
/* シェーダプログラムの適用 */
glUseProgram(gl2Program);

/* attribute 変数に VBO を割り当てて描画 */
glEnableVertexAttribArray(0);
glBindBuffer(GL_ARRAY_BUFFER, buffer);
glVertexAttribPointer(0, 2, GL_FLOAT, GL_FALSE, 0, 0);
glDrawArrays(GL_LINE_LOOP, 0, 4);

/* 後始末 */
glBindBuffer(GL_ARRAY_BUFFER, 0);
glDisableVertexAttribArray(0);
```
