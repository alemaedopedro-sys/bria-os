# Brisa OS

Sistema gamer limpo e moderno, baseado no **Bazzite** (Fedora + KDE Plasma + Steam/Proton),
com o driver NVIDIA proprietário que ainda suporta a GeForce 930MX.

O que o Brisa adiciona por cima do Bazzite:
- nome "Brisa OS" no sistema
- visual escuro e papel de parede próprio, aplicados no primeiro login
- app **Modo Jogo** (liga/desliga o desempenho máximo do processador)
- comando `brisa-teste`, que confere NVIDIA, Vulkan, Wi-Fi, som e Steam e mostra as opções do CS2

---

## 1. Compilar na nuvem (o seu PC não compila nada)

1. Crie uma conta em https://github.com e um repositório **público** chamado `brisa-os`.
2. Envie esta pasta para ele (pelo GitHub Desktop ou com `git push`).
3. No repositório: aba **Actions** > `compilar-brisa-os` > **Run workflow**.
   Leva uns 15-30 min. Quando ficar verde, a imagem está em
   `ghcr.io/alemaedopedro-sys/brisa-os:latest`.
4. Em **Packages** (lado direito do repositório) > `brisa-os` > *Package settings*,
   deixe a visibilidade **Public**.

---

## 2. Testar SEM mexer no Windows

Nada aqui apaga, redimensiona ou altera o disco interno.

### Fase A: teste rápido de hardware (pendrive "live", risco zero)
Mostra se Wi-Fi, som, touchpad e tela funcionam no Linux, sem instalar nada.
1. Baixe o **Fedora KDE Plasma Desktop** (mesma base do Bazzite) e o **Rufus**.
2. Grave o ISO num pendrive de 8 GB ou mais com o Rufus.
3. Reinicie, aperte a tecla do menu de boot (F12, F9 ou Esc, depende da marca) e escolha o pendrive.
4. Escolha "Try / Experimentar". Teste Wi-Fi, som, touchpad e tela. Desligue e tire o pendrive, e o Windows volta como estava.

### Fase B: teste real com o CS2 (instalando num SSD/HD EXTERNO)
Este é o teste de verdade: o sistema completo, rodando o CS2, e o disco interno não é tocado.

Você precisa de:
- o pendrive de 8 GB (instalador)
- um **SSD ou HD externo USB 3 de 128 GB ou mais** (o CS2 sozinho ocupa uns 35 GB)

1. Baixe o ISO do **Bazzite** em https://bazzite.gg. Escolha: notebook, NVIDIA, **GTX 9xx/10xx** (imagem `bazzite-nvidia`, NÃO a "open").
2. Grave no pendrive com o Rufus e dê boot por ele.
3. No instalador, em **Destino da instalação**:
   - **desmarque** o disco `KINGSTON SA400S37480G` (é o Windows);
   - marque **somente** o disco externo e use "Automático".
   Confira duas vezes antes de clicar em instalar.
4. Ao terminar, tire o pendrive. Para usar o Linux, ligue com o disco externo conectado e escolha-o no menu de boot (F12 etc.).
   Sem o disco externo, o PC liga no Windows normalmente.
5. Já no Bazzite, abra o **Konsole** e transforme-o no Brisa OS:
   ```
   rpm-ostree rebase ostree-unverified-registry:ghcr.io/alemaedopedro-sys/brisa-os:latest
   systemctl reboot
   ```
   Depois de reiniciar, troque para a versão assinada, que confere a chave em toda atualização:
   ```
   rpm-ostree rebase ostree-image-signed:docker://ghcr.io/alemaedopedro-sys/brisa-os:latest
   systemctl reboot
   ```
6. Depois de reiniciar, rode `brisa-teste`. Todos os itens devem aparecer como `[OK]`.
7. Instale o CS2 pela Steam e cole em *Propriedades > Opções de inicialização* a linha que o `brisa-teste` mostrou.
   Ligue o app **Modo Jogo** antes de jogar.

Para voltar ao Bazzite original, se algo der errado: `rpm-ostree rollback` e reinicie.

### Fase C (opcional): máquina virtual
Só serve para ver a interface, porque não dá para testar jogos numa máquina virtual.
Exige ativar **Intel VT-x** na BIOS (hoje está desligado).

---

## 3. Dual boot definitivo (só depois que a Fase B der certo)
Isso sim mexe no disco interno. Faça backup antes. O passo a passo fica para quando o teste aprovar.
Libere pelo menos **80 GB** no C: (hoje há uns 45 GB livres).

## Limites conhecidos
- Anti-cheat só de Windows (FACEIT, GamersClub, Valorant, Fortnite, LoL) não funciona. Para esses, use o Windows.
- A 930MX está no último ramo de driver da NVIDIA para placas Maxwell (580). Ela continua funcionando, mas não ganha otimizações novas.
- O desempenho no CS2 deve ficar parecido com o do Windows: uns 30-60 FPS em 720p, tudo no mínimo.
