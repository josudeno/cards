# Asset credits

## `paul.glb` — the character of Paul

Built from the **Microsoft Rocketbox Avatar Library** — https://github.com/microsoft/Microsoft-Rocketbox
(avatar `Assets/Avatars/Adults/Male_Adult_21`, and the motion-capture clips `m_idle_neutral_01`, `m_walk_neutral_01`,
`m_walk_slow_01`, `m_run_neutral_01`, `m_gestic_talk_neutral_01`, `m_crouch_idle`, `m_cheer_01`).

Changes made for this game (see `tools/hero/`): the robe was re-coloured to undyed linen and its modern buttons and
pocket removed, the shoes re-coloured as leather, the patterned head-cloth replaced with plain wool, textures reduced to
1024 px, clips trimmed, facial-bone tracks dropped, and everything packed into one glTF file in metres.

## `animals.glb` — the camels, donkeys and horses

From the same library: `Assets/Animals/Camel_OneHump_01`, `Assets/Animals/Donkey_Grey_01`, `Assets/Animals/Horse_Brown_Saddle_01`
and `Assets/Animals/Horse_LightBrown_Saddle_01`, textures reduced to 1024 px
and packed into one glTF file in metres. The models have no animation clips; the game animates their skeletons itself
(`js/fauna.js`). Rebuild with `tools/hero/animals_build.html`.

Both files are covered by this licence:

```
MIT License

Copyright (c) 2020 Microsoft

Permission is hereby granted, free of charge, to any person obtaining a copy
of this software and associated documentation files (the "Software"), to deal
in the Software without restriction, including without limitation the rights
to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
copies of the Software, and to permit persons to whom the Software is
furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in all
copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
SOFTWARE.
```
