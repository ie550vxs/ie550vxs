<<<<<<< HEAD
<div align="center">

![Profile views](https://komarev.com/ghpvc/?username=zxjljgugvj&style=for-the-badge&color=blueviolet)
![GitHub followers](https://img.shields.io/github/followers/zxjljgugvj?style=for-the-badge&logo=github)

![Discord](https://discord.gg/PesawAs6ew)


<img src="assets/banner.svg" width="100%" alt="Animated developer banner">

</div>

---

## About Me | Про мене

- 💻 Developer from Ukraine.
- 🛠️ I enjoy creating utilities, automation tools, bots, and game-related projects.
- 🚀 Learning and experimenting with Python, PowerShell, C#, Java, and Git.
- 🇺🇦 Створюю утиліти, автоматизацію та програмні проєкти.
- 🧠 Вивчаю нові технології та вдосконалюю свої навички.

## 🧰 Tech Stack

![Python](https://img.shields.io/badge/Python-3776AB?style=for-the-badge&logo=python&logoColor=white)
![PowerShell](https://img.shields.io/badge/PowerShell-5391FE?style=for-the-badge&logo=powershell&logoColor=white)
![CSharp](https://img.shields.io/badge/C%23-239120?style=for-the-badge&logo=csharp&logoColor=white)
![Java](https://img.shields.io/badge/Java-ED8B00?style=for-the-badge&logo=openjdk&logoColor=white)
![Git](https://img.shields.io/badge/Git-F05032?style=for-the-badge&logo=git&logoColor=white)
![GitHub](https://img.shields.io/badge/GitHub-181717?style=for-the-badge&logo=github&logoColor=white)

## 🚀 My Projects | Мої проєкти

- 🖥️ [PC Info](https://github.com/zxjljgugvj/Pc-info)
- ⚙️ [RAM and CPU Optimizer](https://github.com/zxjljgugvj/optimizator-ram-and-cpu)
- 🎮 [Minecraft Optimizer](https://github.com/zxjljgugvj/optimizator_minecraft)
- 📡 [UDP Transfer](https://github.com/zxjljgugvj/UDP-Transfer)

## 📊 GitHub Statistics

<div align="center">

<img height="170" src="https://github-readme-stats.vercel.app/api?username=zxjljgugvj&show_icons=true&theme=tokyonight&hide_border=true" alt="GitHub statistics">

<img height="170" src="https://github-readme-stats.vercel.app/api/top-langs/?username=zxjljgugvj&layout=compact&theme=tokyonight&hide_border=true" alt="Most used languages">

<img width="95%" src="https://github-readme-streak-stats.herokuapp.com/?user=zxjljgugvj&theme=tokyonight&hide_border=true" alt="Contribution streak">

</div>

## 🐍 Contribution Snake

![Contribution snake](https://raw.githubusercontent.com/zxjljgugvj/zxjljgugvj/output/github-contribution-grid-snake-dark.svg)

## 🎯 My Goals | Мої цілі

- [ ] Build useful software.
- [ ] Improve my programming skills.
- [ ] Make my projects easier to use.
- [ ] Створювати корисні програми.
- [ ] Розвиватися як розробник.

## Find Me on GitHub

**[github.com/zxjljgugvj](https://github.com/zxjljgugvj)**

<div align="center">

### Thanks for visiting! Дякую за візит!

</div>
=======
# OPTIMIZER

### Windows RAM & CPU Optimizer

A Windows optimization tool for **RAM, CPU, gaming performance, TEMP files and DNS**.

>  **Run the BAT files as Administrator.**

---

#  Versions

This project contains two main versions.

##  `clear ram with RAMMAP.bat`

This version uses **RAMMap** for additional memory optimization.

It performs:

1. Disables Windows Update services
2. Cleans `%TEMP%`
3. Cleans `C:\Windows\Temp`
4. Flushes the local DNS resolver cache
5. Optimizes RAM using **RAMMap**
6. Optimizes CPU performance
7. Stops selected Xbox services
8. Stops Windows Search
9. Stops SysMain
10. Stops DiagTrack
11. Stops the Print Spooler
12. Enables the High Performance power plan

### ⚠ RAMMap

RAMMap must be located in:

```text
NOT_DELETE\RAMMap64.exe
```

The BAT file uses RAMMap to perform additional memory cleanup.

---

#  `clear ram without RAMMAP.bat`

This version works **without RAMMap**.

It uses Windows and PowerShell commands for RAM optimization.

It performs:

1. Disables Windows Update services
2. Cleans `%TEMP%`
3. Cleans `C:\Windows\Temp`
4. Flushes the local DNS resolver cache
5. Optimizes RAM using PowerShell
6. Optimizes CPU performance
7. Stops selected Xbox services
8. Stops Windows Search
9. Stops SysMain
10. Stops DiagTrack
11. Stops the Print Spooler
12. Enables the High Performance power plan

###  No RAMMap required

You only need the BAT file.

---

#  OPTIMIZER v2.0 LITE

The newer v2.0 LITE version is a more advanced version of the optimizer.

It **does not require RAMMap**.

### Features

* 🧠 RAM Optimization
* ⚡ CPU Optimizer PRO
* 🎮 Gaming Mode
* 🧹 TEMP Cleaner
* 🌐 DNS Cleaner
* 📊 CPU/RAM monitoring
* 🔄 Experimental optimization loops
* 🧠 Smart Mode
* 🔥 High CPU load optimization
* ⚙️ Restore Settings

---

#  Experimental

The v2.0 LITE version contains an **Experimental** section.

Available loops:

```text
[1] RAM LOOP
[2] CPU LOOP
[3] TEMP LOOP
[4] DNS LOOP
[5] LOOP ALL
```

---

#  LOOP ALL

`LOOP ALL` automatically monitors and optimizes the system.

You can select:

```text
[1] 5 seconds
[2] 30 seconds
[3] 50 seconds
[4] Smart Mode
```

##  Smart Mode

Smart Mode checks the system automatically and only performs certain optimizations when necessary.

### RAM

```text
RAM < 40%  → Skip optimization
RAM ≥ 40%  → Optimize RAM
```

### CPU

```text
CPU < 85%  → Normal monitoring
CPU ≥ 85%  → Apply high-load optimization
```

Additional CPU optimization is performed periodically.

### Automatic intervals

| Operation        |          Interval |
| ---------------- | ----------------: |
| RAM check        | Selected interval |
| CPU check        | Selected interval |
| CPU optimization |         5 minutes |
| TEMP cleanup     |         5 minutes |
| DNS flush        |        10 minutes |

Press **Q** to stop `LOOP ALL`.

---

#  CPU Optimizer PRO

CPU Optimizer PRO configures Windows performance settings.

It can:

* Enable High Performance mode
* Configure CPU scheduling
* Configure multimedia scheduling
* Configure the Windows Games profile
* Adjust the active application priority

> Performance improvements depend on the computer and workload.

---

#  Gaming Mode

Gaming Mode prepares Windows for gaming.

It can:

* Enable High Performance mode
* Stop selected Xbox background services
* Stop diagnostic tracking
* Apply performance settings

---

#  TEMP Cleaner

The optimizer cleans:

```text
%TEMP%
C:\Windows\Temp
```

Files currently being used by Windows are skipped.

---

#  DNS Cleaner

The optimizer flushes the Windows DNS cache using:

```text
ipconfig /flushdns
```

---

#  Restore Settings

v2.0 includes a **Restore Settings** option.

It restores the performance settings changed by v2.0 and switches Windows back to the **Balanced** power plan.

> Windows Update is not modified by v2.0 LITE.

---

#  Requirements

* Windows 10 or newer
* Administrator privileges
* PowerShell
* Command Prompt

### RAMMap version additionally requires:

```text
RAMMap64.exe
```

---

#  Example folder structure

```text
optimizator-ram-and-cpu/
│
├── clear ram with RAMMAP.bat
├── clear ram without RAMMAP.bat
├── Optimizer v2.0 LITE.bat
│
└── NOT_DELETE/
    └── RAMMap64.exe
```

---

#  Important

This project changes Windows services, power settings and some performance-related registry settings.

Use **Restore Settings** if you want to undo the v2.0 performance changes.

Results can vary depending on your hardware and Windows configuration.

---

#  Credits

Thank you **@RuslOFFICIAL** for helping me with this project!

---

#  Project

**OPTIMIZER — RAM & CPU Optimization Tool**

### Current version

**v2.0 LITE**
>>>>>>> 4d9b249 (Initial commit.)
