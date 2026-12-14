# Analise 01 - Filtros ativos. Gera os Bodes teoricos em SVG (imgs/geradas),
# os comparativos com o Proteus (quando os .DAT existem) e imprime as tabelas usadas no .md.
# Modelo do ampop: polo dominante, A(f) = A0 / (1 + j f A0/GBW).
# Nao inversor de ganho K: Acl = A / (1 + A/K).
# Sallen-Key (VCVS, Figura 8.3 do Pertence): C1 da entrada + ao terra, C2 de realimentacao,
# H = Acl / (s^2 R1 R2 C1 C2 + s [C1 (R1 + R2) + R1 C2 (1 - Acl)] + 1).
# Uso: powershell -ExecutionPolicy Bypass -File scripts/gerar_graficos.ps1

Add-Type -ReferencedAssemblies System.Numerics -TypeDefinition @'
using System; using System.Numerics;
public static class FT {
  public static Complex PA(double f, double fc) { Complex s = new Complex(0, f / fc); return s / (1 + s); }
  public static Complex PB(double f, double fc) { return 1 / (new Complex(1, f / fc)); }
  public static Complex Amp(double f, double K, double gbw, double a0) {
    Complex A = a0 / (new Complex(1, f * a0 / gbw)); return A / (1 + A / K); }
  public static Complex SK(double f, double R1, double R2, double C1, double C2, Complex K) {
    Complex s = new Complex(0, 2 * Math.PI * f);
    return K / (s * s * R1 * R2 * C1 * C2 + s * (C1 * (R1 + R2) + R1 * C2 * (1 - K)) + 1); }
  public static Complex Mul(Complex a, Complex b) { return a * b; }
}
'@

$inv = [Globalization.CultureInfo]::InvariantCulture
$pt  = [Globalization.CultureInfo]::GetCultureInfo('pt-BR')
$raiz   = Split-Path $PSScriptRoot -Parent   # pasta da atividade
$outDir = Join-Path $raiz 'imgs/geradas'
$PI2 = 2 * [Math]::PI

# ---------- componentes ----------
$TL = @{ gbw = 3e6; a0 = 2e5 }      # TL082: GBW 3 MHz, A0 106 dB
$LM = @{ gbw = 1e6; a0 = 1e5 }      # LM324: GBW 1 MHz, A0 100 dB
# Itens 1 e 2 (Quadro-Projeto 4): C = 10/fc -> 47 nF; R1 = 1/(wc C) -> 15 k
$fcPA = 1 / ($PI2 * 15e3 * 47e-9)
$K1 = 1 + 44e3 / 22e3               # item 1: R2 = 22 k, R3 = 44 k (22 k + 22 k)
$K2 = 1 + 435e3 / 15e3              # item 2: R2 = 15 k, R3 = 435 k (430 k + 5,1 k)
# Item 3 (Quadro-Projeto 1): C = 10/fc -> 1 nF; R1 -> 16 k
$fcPB = 1 / ($PI2 * 16e3 * 1e-9)
$K3 = 1 + 162e3 / 18e3              # R2 = 18 k, R3 = 162 k (150 k + 12 k)
# Item 4 (Quadro-Projeto 3 + Quadro-Projeto 1): Butterworth n = 5, fc = 1 kHz, KT = 10, K = 10^(1/3) por estagio
$C5 = 10e-9
$E1 = @{ R1 = 9.1e3; R2 = 27e3; K = 1 + 78.6e3 / 68e3 }    # a = 1,618034
$E2 = @{ R1 = 20e3;  R2 = 13e3; K = 1 + 71.6e3 / 62e3 }    # a = 0,618034
$E3 = @{ R1 = 16e3;             K = 1 + 34.6e3 / 30e3 }    # primeira ordem, por ultimo
$fc5 = 1e3
$curvas = @{
    rc_pa  = { param($f) [FT]::PA($f, $fcPA) }
    item1  = { param($f) [FT]::Mul([FT]::PA($f, $fcPA), [FT]::Amp($f, $K1, $TL.gbw, $TL.a0)) }
    item2  = { param($f) [FT]::Mul([FT]::PA($f, $fcPA), [FT]::Amp($f, $K2, $TL.gbw, $TL.a0)) }
    rc_pb  = { param($f) [FT]::PB($f, $fcPB) }
    item3_tl082 = { param($f) [FT]::Mul([FT]::PB($f, $fcPB), [FT]::Amp($f, $K3, $TL.gbw, $TL.a0)) }
    item3_lm324 = { param($f) [FT]::Mul([FT]::PB($f, $fcPB), [FT]::Amp($f, $K3, $LM.gbw, $LM.a0)) }
    e1 = { param($f) [FT]::SK($f, $E1.R1, $E1.R2, $C5, $C5, [FT]::Amp($f, $E1.K, $TL.gbw, $TL.a0)) }
    e2 = { param($f) [FT]::Mul((& $curvas.e1 $f), [FT]::SK($f, $E2.R1, $E2.R2, $C5, $C5, [FT]::Amp($f, $E2.K, $TL.gbw, $TL.a0))) }
    e3 = { param($f) [FT]::Mul((& $curvas.e2 $f), [FT]::Mul([FT]::PB($f, 1 / ($PI2 * $E3.R1 * $C5)), [FT]::Amp($f, $E3.K, $TL.gbw, $TL.a0))) }
}

# ---------- amostragem com fase desenrolada ----------
$lfMin = 0; $lfMax = [Math]::Log10(2e8); $NP = 1500
function Amostra($nome) {
    $fn = $curvas[$nome]; $ant = $null
    $r = New-Object 'Collections.Generic.List[double[]]'
    for ($i = 0; $i -le $NP; $i++) {
        $f = [Math]::Pow(10, $lfMin + ($lfMax - $lfMin) * $i / $NP)
        $h = & $fn $f
        $ph = $h.Phase * 180 / [Math]::PI
        if ($null -ne $ant) { while ($ph - $ant -gt 180) { $ph -= 360 }; while ($ph - $ant -lt -180) { $ph += 360 } }
        $ant = $ph
        $r.Add([double[]]@($f, (20 * [Math]::Log10($h.Magnitude)), $ph))
    }
    , $r
}
$dados = @{}
foreach ($k in $curvas.Keys) { $dados[$k] = Amostra $k }

# interpola a coluna $col em f (escala log)
function Em($d, $f, $col) {
    for ($i = 1; $i -lt $d.Count; $i++) {
        if ($d[$i][0] -ge $f) {
            $t = ([Math]::Log10($f) - [Math]::Log10($d[$i - 1][0])) / ([Math]::Log10($d[$i][0]) - [Math]::Log10($d[$i - 1][0]))
            return $d[$i - 1][$col] + $t * ($d[$i][$col] - $d[$i - 1][$col])
        }
    }
    $d[$d.Count - 1][$col]
}
# frequencias em que o ganho cruza $nivel (dB)
function Cruzamentos($d, $nivel) {
    for ($i = 1; $i -lt $d.Count; $i++) {
        $a = $d[$i - 1][1] - $nivel; $b = $d[$i][1] - $nivel
        if (($a -lt 0 -and $b -ge 0) -or ($a -ge 0 -and $b -lt 0)) {
            $t = $a / ($a - $b)
            [Math]::Pow(10, [Math]::Log10($d[$i - 1][0]) + $t * ([Math]::Log10($d[$i][0]) - [Math]::Log10($d[$i - 1][0])))
        }
    }
}
function Inclinacao($d, $fa, $fb) { ((Em $d $fb 1) - (Em $d $fa 1)) / ([Math]::Log10($fb) - [Math]::Log10($fa)) }

function N($x) { ([double]$x).ToString('0.##', $inv) }
function Fmt-Freq($f) {
    if ($f -ge 1e6) { return ($f / 1e6).ToString('0.##', $pt) + ' MHz' }
    if ($f -ge 1e3) { return ($f / 1e3).ToString('0.##', $pt) + ' kHz' }
    return $f.ToString('0.#', $pt) + ' Hz'
}

# ---------- desenho ----------
$W = 900; $x0 = 80; $x1 = 860; $gTop = 60; $gBot = 330; $pTop = 390; $pBot = 590; $H = 650
function X($f) { $x0 + ([Math]::Log10($f) - $lfMin) / ($lfMax - $lfMin) * ($x1 - $x0) }

# $series: lista de @{ d = dados; cor; nome; tracejado }
# $eixo: @{ gMin; gMax; gPasso; pMin; pMax; pPasso; legX; legY }
# $notas: marcacoes sobre o grafico, desenhadas por cima das curvas
#   @{ tipo = 'vlinha'; f; texto }                                  linha vertical nos dois paineis
#   @{ tipo = 'ponto'; painel = 'g'|'p'; f; v; cor; texto; dx; dy; ancora }   ponto com rotulo
#   @{ tipo = 'texto'; painel; f; v; cor; texto; ancora }           rotulo solto
#   @{ tipo = 'inclinacao'; d; fa; fb; cor; texto; desl }           rotulo alinhado ao trecho da curva de ganho
function Notas-Svg($s, $notas, $YG, $YP, $temFase) {
    $halo = "paint-order='stroke' stroke='white' stroke-width='3.5' stroke-linejoin='round'"
    foreach ($n in $notas) {
        $cor = if ($n.cor) { $n.cor } else { '#333' }
        switch ($n.tipo) {
            'vlinha' {
                $x = N (X $n.f); $yb = if ($temFase) { $pBot } else { $gBot }
                [void]$s.AppendLine("<line x1='$x' y1='$gTop' x2='$x' y2='$yb' stroke='#555' stroke-width='1.2' stroke-dasharray='4 3'/>")
                [void]$s.AppendLine("<text x='$x' y='$($gTop - 6)' font-size='14' font-weight='bold' text-anchor='middle' fill='#333'>$($n.texto)</text>")
            }
            'ponto' {
                $y = if ($n.painel -eq 'p') { & $YP $n.v } else { & $YG $n.v }
                $x = X $n.f; $dx = if ($null -ne $n.dx) { $n.dx } else { 8 }; $dy = if ($null -ne $n.dy) { $n.dy } else { -8 }
                $anc = if ($n.ancora) { $n.ancora } else { 'start' }
                if ($n.oco) { [void]$s.AppendLine("<circle cx='$(N $x)' cy='$(N $y)' r='4.5' fill='white' stroke='$cor' stroke-width='2'/>") } else { [void]$s.AppendLine("<circle cx='$(N $x)' cy='$(N $y)' r='4.5' fill='$cor' stroke='white' stroke-width='1.5'/>") }
                if ($n.texto) {
                    [void]$s.AppendLine("<line x1='$(N $x)' y1='$(N $y)' x2='$(N ($x + $dx * 0.8))' y2='$(N ($y + $dy * 0.8))' stroke='$cor' stroke-width='1'/>")
                    [void]$s.AppendLine("<text x='$(N ($x + $dx))' y='$(N ($y + $dy))' dy='4' font-size='14' font-weight='bold' text-anchor='$anc' fill='$cor' $halo>$($n.texto)</text>")
                }
            }
            'texto' {
                $y = if ($n.painel -eq 'p') { & $YP $n.v } else { & $YG $n.v }
                $anc = if ($n.ancora) { $n.ancora } else { 'start' }
                [void]$s.AppendLine("<text x='$(N (X $n.f))' y='$(N $y)' dy='4' font-size='14' font-weight='bold' text-anchor='$anc' fill='$cor' $halo>$($n.texto)</text>")
            }
            'inclinacao' {
                $xa = X $n.fa; $xb = X $n.fb; $ya = & $YG (Em $n.d $n.fa 1); $yb = & $YG (Em $n.d $n.fb 1)
                $ang = [Math]::Atan2($yb - $ya, $xb - $xa) * 180 / [Math]::PI
                $desl = if ($null -ne $n.desl) { $n.desl } else { -8 }
                $xm = ($xa + $xb) / 2; $ym = ($ya + $yb) / 2
                $rad = ($ang - 90) * [Math]::PI / 180
                $xt = $xm - $desl * [Math]::Cos($rad); $yt = $ym - $desl * [Math]::Sin($rad)
                [void]$s.AppendLine("<text x='$(N $xt)' y='$(N $yt)' font-size='14' font-weight='bold' text-anchor='middle' fill='$cor' transform='rotate($(N $ang) $(N $xt) $(N $yt))' $halo>$($n.texto)</text>")
            }
            'taxa' {
                # dois pontos usados no calculo da taxa, com o triangulo de inclinacao (horizontal em fa, vertical em fb)
                $xa = X $n.fa; $xb = X $n.fb; $ya = & $YG (Em $n.d $n.fa 1); $yb = & $YG (Em $n.d $n.fb 1)
                [void]$s.AppendLine("<polyline points='$(N $xa),$(N $ya) $(N $xb),$(N $ya) $(N $xb),$(N $yb)' fill='none' stroke='$cor' stroke-width='1.2' stroke-dasharray='3 2'/>")
                foreach ($p in @(@($xa, $ya), @($xb, $yb))) { [void]$s.AppendLine("<rect x='$(N ($p[0] - 4.5))' y='$(N ($p[1] - 4.5))' width='9' height='9' fill='white' stroke='$cor' stroke-width='2'/>") }
                if ($n.texto) {
                    $dx = if ($null -ne $n.dx) { $n.dx } else { 8 }; $dy = if ($null -ne $n.dy) { $n.dy } else { 0 }
                    $anc = if ($n.ancora) { $n.ancora } else { 'start' }
                    [void]$s.AppendLine("<text x='$(N ($xb + $dx))' y='$(N (($ya + $yb) / 2 + $dy))' dy='4' font-size='14' font-weight='bold' text-anchor='$anc' fill='$cor' $halo>$($n.texto)</text>")
                }
            }
        }
    }
}

function Bode-Svg($arquivo, $titulo, $series, $eixo, [switch]$soGanho, $notas) {
    $gMin = $eixo.gMin; $gMax = $eixo.gMax; $pMin = $eixo.pMin; $pMax = $eixo.pMax
    $YG = { param($v) $gBot - ($v - $gMin) / ($gMax - $gMin) * ($gBot - $gTop) }
    $YP = { param($v) $pBot - ($v - $pMin) / ($pMax - $pMin) * ($pBot - $pTop) }
    $alt = if ($soGanho) { $gBot + 45 } else { $H }
    $paineis = if ($soGanho) { , @($gTop, $gBot) } else { @(, @($gTop, $gBot)) + @(, @($pTop, $pBot)) }
    $rot = @('1 Hz', '10 Hz', '100 Hz', '1 kHz', '10 kHz', '100 kHz', '1 MHz', '10 MHz', '100 MHz')
    $s = New-Object Text.StringBuilder
    [void]$s.AppendLine("<svg xmlns='http://www.w3.org/2000/svg' width='$W' height='$alt' viewBox='0 0 $W $alt' font-family='Arial, Helvetica, sans-serif'>")
    [void]$s.AppendLine("<rect width='100%' height='100%' fill='white'/>")
    [void]$s.AppendLine("<defs><clipPath id='cg'><rect x='$x0' y='$gTop' width='$($x1 - $x0)' height='$($gBot - $gTop)'/></clipPath><clipPath id='cp'><rect x='$x0' y='$pTop' width='$($x1 - $x0)' height='$($pBot - $pTop)'/></clipPath></defs>")
    [void]$s.AppendLine("<text x='$(($x0 + $x1) / 2)' y='30' font-size='17' font-weight='bold' text-anchor='middle' fill='#222'>$titulo</text>")
    foreach ($pan in $paineis) {
        for ($d = 0; $d -le 8; $d++) {
            for ($k = 2; $k -le 9; $k++) {
                $fv = $k * [Math]::Pow(10, $d); if ($fv -gt 2e8) { continue }
                $x = N (X $fv)
                [void]$s.AppendLine("<line x1='$x' y1='$($pan[0])' x2='$x' y2='$($pan[1])' stroke='#e6e6e6' stroke-width='1'/>")
            }
            $x = N (X ([Math]::Pow(10, $d)))
            [void]$s.AppendLine("<line x1='$x' y1='$($pan[0])' x2='$x' y2='$($pan[1])' stroke='#bdbdbd' stroke-width='1'/>")
            [void]$s.AppendLine("<text x='$x' y='$($pan[1] + 16)' font-size='13' text-anchor='middle' fill='#444'>$($rot[$d])</text>")
        }
        [void]$s.AppendLine("<rect x='$x0' y='$($pan[0])' width='$($x1 - $x0)' height='$($pan[1] - $pan[0])' fill='none' stroke='#555'/>")
    }
    for ($v = $gMin; $v -le $gMax; $v += $eixo.gPasso) {
        $y = N (& $YG $v)
        [void]$s.AppendLine("<line x1='$x0' y1='$y' x2='$x1' y2='$y' stroke='#bdbdbd' stroke-width='1'/><text x='$($x0 - 6)' y='$y' dy='4' font-size='13' text-anchor='end' fill='#444'>$v</text>")
    }
    [void]$s.AppendLine("<text x='22' y='195' font-size='14' text-anchor='middle' fill='#222' transform='rotate(-90 22 195)'>Ganho (dB)</text>")
    if (-not $soGanho) {
        for ($v = $pMin; $v -le $pMax; $v += $eixo.pPasso) {
            $y = N (& $YP $v)
            [void]$s.AppendLine("<line x1='$x0' y1='$y' x2='$x1' y2='$y' stroke='#bdbdbd' stroke-width='1'/><text x='$($x0 - 6)' y='$y' dy='4' font-size='13' text-anchor='end' fill='#444'>$v&#176;</text>")
        }
        [void]$s.AppendLine("<text x='22' y='490' font-size='14' text-anchor='middle' fill='#222' transform='rotate(-90 22 490)'>Fase (graus)</text>")
    }
    [void]$s.AppendLine("<text x='$(($x0 + $x1) / 2)' y='$($alt - 14)' font-size='14' text-anchor='middle' fill='#222'>Frequ&#234;ncia</text>")
    $leg = 0
    foreach ($c in $series) {
        $dash = if ($c.tracejado) { " stroke-dasharray='6 4'" } else { '' }
        $lg = if ($c.fino) { 1.5 } else { 2 }
        $pg = ($c.d | ForEach-Object { "$(N (X $_[0])),$(N (& $YG ([Math]::Max($_[1], $gMin - 50))))" }) -join ' '
        [void]$s.AppendLine("<g clip-path='url(#cg)'><polyline points='$pg' fill='none' stroke='$($c.cor)' stroke-width='$lg'$dash/></g>")
        if (-not $soGanho) {
            $pp = ($c.d | ForEach-Object { "$(N (X $_[0])),$(N (& $YP $_[2]))" }) -join ' '
            [void]$s.AppendLine("<g clip-path='url(#cp)'><polyline points='$pp' fill='none' stroke='$($c.cor)' stroke-width='$lg'$dash/></g>")
        }
        $ly = $eixo.legY + 20 * $leg
        [void]$s.AppendLine("<line x1='$($eixo.legX)' y1='$ly' x2='$($eixo.legX + 25)' y2='$ly' stroke='$($c.cor)' stroke-width='2'$dash/><text x='$($eixo.legX + 30)' y='$($ly + 4)' font-size='14' fill='#222'>$($c.nome)</text>")
        $leg++
    }
    if ($notas) { Notas-Svg $s $notas $YG $YP (-not $soGanho) }
    [void]$s.AppendLine('</svg>')
    [IO.File]::WriteAllText((Join-Path $outDir $arquivo), $s.ToString(), (New-Object Text.UTF8Encoding $false))
}

$AZ = '#1f77b4'; $VD = '#2ca02c'; $VM = '#d62728'; $CZ = '#7f7f7f'; $RX = '#9467bd'

# ---------- graficos teoricos com os pontos de referencia marcados ----------
function F1($x) { $x.ToString('0.0', $pt) }
function Corte($d, [switch]$pa) { $g = if ($pa) { ($d | ForEach-Object { $_[1] } | Measure-Object -Maximum).Maximum } else { $d[0][1] }; @(Cruzamentos $d ($g - 3.0103)) }
$dBIni = 1.0   # inicio da atenuacao: ganho 1 dB abaixo do patamar da banda passante
function Inicio($d, [switch]$pa) { $g = if ($pa) { ($d | ForEach-Object { $_[1] } | Measure-Object -Maximum).Maximum } else { $d[0][1] }; @(Cruzamentos $d ($g - $dBIni))[0] }
function NotaIni($d, $f, $cor, $dx, $dy, $anc) { @{ tipo = 'ponto'; painel = 'g'; f = $f; v = (Em $d $f 1); cor = $cor; oco = $true; texto = "in&#237;cio da atenua&#231;&#227;o (&#8722;1 dB): $(Fmt-Freq $f)"; dx = $dx; dy = $dy; ancora = $anc } }
$cPA1 = Corte $dados.item1 -pa; $cPA2 = Corte $dados.item2 -pa
$cPB = (Corte $dados.rc_pb)[0]; $corte5 = (Corte $dados.e3)[0]
$pTL = $TL.gbw / $K3; $pLM = $LM.gbw / $K3

Bode-Svg 'bode_teorico_itens_1_2.svg' 'Passa-alta de 1&#170; ordem, fc = 226 Hz, TL082 (te&#243;rico)' @(
    @{ d = $dados.rc_pa; cor = $CZ; nome = 'antes da parte ativa (RC)'; tracejado = $true },
    @{ d = $dados.item1; cor = $AZ; nome = 'item 1: sa&#237;da, ganho 3' },
    @{ d = $dados.item2; cor = $VM; nome = 'item 2: sa&#237;da, ganho 30' }
) @{ gMin = -60; gMax = 40; gPasso = 20; pMin = -180; pMax = 90; pPasso = 45; legX = 380; legY = 270 } -notas @(
    @{ tipo = 'vlinha'; f = $fcPA; texto = "fc (&#8722;3 dB) = $([Math]::Round($fcPA)) Hz" },
    @{ tipo = 'texto'; painel = 'g'; f = 3e3; v = 34; cor = $VM; texto = 'K = 30: 29,5 dB'; ancora = 'middle' },
    @{ tipo = 'texto'; painel = 'g'; f = 3e3; v = 14; cor = $AZ; texto = 'K = 3: 9,5 dB'; ancora = 'middle' },
    @{ tipo = 'texto'; painel = 'g'; f = 3e3; v = -6; cor = $CZ; texto = 'RC: 0 dB'; ancora = 'middle' },
    @{ tipo = 'ponto'; painel = 'g'; f = $fcPA; v = (Em $dados.item2 $fcPA 1); cor = $VM; texto = '26,5 dB (&#8722;3 dB)'; dx = -10; dy = -12; ancora = 'end' },
    @{ tipo = 'ponto'; painel = 'g'; f = $fcPA; v = (Em $dados.item1 $fcPA 1); cor = $AZ; texto = '6,5 dB (&#8722;3 dB)'; dx = -10; dy = -6; ancora = 'end' },
    @{ tipo = 'ponto'; painel = 'g'; f = $fcPA; v = (Em $dados.rc_pa $fcPA 1); cor = $CZ; texto = '&#8722;3 dB'; dx = -10; dy = 14; ancora = 'end' },
    (NotaIni $dados.item1 (Inicio $dados.item1 -pa) $AZ 12 16 'start'),
    @{ tipo = 'inclinacao'; d = $dados.item1; fa = 4; fb = 40; cor = $AZ; texto = '&#8722;20 dB/d&#233;c'; desl = -9 },
    @{ tipo = 'ponto'; painel = 'g'; f = $cPA2[1]; v = (Em $dados.item2 $cPA2[1] 1); cor = $VM; texto = "$([Math]::Round($cPA2[1] / 1e3)) kHz = GBW/30"; dx = 10; dy = -14 },
    @{ tipo = 'ponto'; painel = 'g'; f = $cPA1[1]; v = (Em $dados.item1 $cPA1[1] 1); cor = $AZ; texto = "$(([Math]::Round($cPA1[1] / 1e5) / 10).ToString('0.#', $pt)) MHz = GBW/3"; dx = 10; dy = -14 },
    @{ tipo = 'ponto'; painel = 'p'; f = $fcPA; v = 45; cor = '#333'; texto = '+45&#176; em fc'; dx = 10; dy = -12 },
    @{ tipo = 'texto'; painel = 'p'; f = 3; v = 72; cor = '#333'; texto = 'abaixo de fc: +90&#176;' },
    @{ tipo = 'texto'; painel = 'p'; f = 2e6; v = -112; cor = '#333'; texto = 'polo do ampop: &#8722;90&#176;'; ancora = 'middle' }
)

Bode-Svg 'bode_teorico_item_3.svg' 'Passa-baixa de 1&#170; ordem, fc = 9,95 kHz, ganho 10 (te&#243;rico)' @(
    @{ d = $dados.rc_pb; cor = $CZ; nome = 'antes da parte ativa (RC)'; tracejado = $true },
    @{ d = $dados.item3_tl082; cor = $AZ; nome = 'sa&#237;da com TL082 (GBW 3 MHz)' },
    @{ d = $dados.item3_lm324; cor = $VM; nome = 'sa&#237;da com LM324 (GBW 1 MHz)' }
) @{ gMin = -120; gMax = 40; gPasso = 20; pMin = -180; pMax = 0; pPasso = 45; legX = 100; legY = 270 } -notas @(
    @{ tipo = 'vlinha'; f = $cPB; texto = "fc (&#8722;3 dB) = $(Fmt-Freq $cPB)" },
    @{ tipo = 'texto'; painel = 'g'; f = 30; v = 26; cor = '#333'; texto = 'K = 10: 20 dB'; ancora = 'middle' },
    @{ tipo = 'texto'; painel = 'g'; f = 30; v = -7; cor = $CZ; texto = 'RC: 0 dB'; ancora = 'middle' },
    @{ tipo = 'ponto'; painel = 'g'; f = $cPB; v = (Em $dados.item3_tl082 $cPB 1); cor = $AZ; texto = '17 dB (&#8722;3 dB)'; dx = 10; dy = -14 },
    @{ tipo = 'ponto'; painel = 'g'; f = $cPB; v = (Em $dados.rc_pb $cPB 1); cor = $CZ; texto = '&#8722;3 dB'; dx = -10; dy = 10; ancora = 'end' },
    @{ tipo = 'ponto'; painel = 'g'; f = $pLM; v = (Em $dados.item3_lm324 $pLM 1); cor = $VM; texto = "polo do LM324: GBW/K = $(Fmt-Freq $pLM)"; dx = 10; dy = -30 },
    @{ tipo = 'ponto'; painel = 'g'; f = $pTL; v = (Em $dados.item3_tl082 $pTL 1); cor = $AZ; texto = "polo do TL082: $(Fmt-Freq $pTL)"; dx = 14; dy = -6 },
    (NotaIni $dados.item3_tl082 (Inicio $dados.item3_tl082) $AZ -12 30 'end'),
    @{ tipo = 'inclinacao'; d = $dados.rc_pb; fa = 1.5e7; fb = 1.5e8; cor = $CZ; texto = 'RC: &#8722;20 dB/d&#233;c'; desl = -9 },
    @{ tipo = 'inclinacao'; d = $dados.item3_lm324; fa = 1.5e6; fb = 1.2e7; cor = $VM; texto = 'LM324: &#8722;40 dB/d&#233;c'; desl = 13 },
    @{ tipo = 'ponto'; painel = 'p'; f = $cPB; v = (Em $dados.item3_lm324 $cPB 2); cor = '#333'; texto = 'em fc: &#8722;45&#176; RC, &#8722;47&#176; TL082, &#8722;50&#176; LM324'; dx = 10; dy = -14 },
    @{ tipo = 'texto'; painel = 'p'; f = 3e6; v = -80; cor = $CZ; texto = 'RC: &#8722;90&#176;'; ancora = 'middle' },
    @{ tipo = 'texto'; painel = 'p'; f = 4e7; v = -160; cor = '#333'; texto = 'RC + ampop: &#8722;180&#176;'; ancora = 'middle' }
)

Bode-Svg 'bode_teorico_item_4.svg' 'Passa-baixa Butterworth de 5&#170; ordem, fc = 1 kHz, ganho 10 (te&#243;rico)' @(
    @{ d = $dados.e1; cor = $VD; nome = 'sa&#237;da do est&#225;gio 1 (a = 1,618)'; fino = $true },
    @{ d = $dados.e2; cor = $RX; nome = 'sa&#237;da do est&#225;gio 2 (a = 0,618)'; fino = $true },
    @{ d = $dados.e3; cor = $VM; nome = 'sa&#237;da do filtro (est&#225;gio 3, 1&#170; ordem)' }
) @{ gMin = -160; gMax = 40; gPasso = 40; pMin = -720; pMax = 0; pPasso = 90; legX = 100; legY = 270 } -notas @(
    @{ tipo = 'vlinha'; f = $corte5; texto = "fc (&#8722;3 dB) = $([Math]::Round($corte5)) Hz" },
    @{ tipo = 'texto'; painel = 'g'; f = 50; v = 31; cor = '#333'; texto = 'K = 2,15 por est&#225;gio: 6,7 / 13,3 / 20 dB'; ancora = 'middle' },
    @{ tipo = 'ponto'; painel = 'g'; f = $corte5; v = (Em $dados.e3 $corte5 1); cor = $VM; texto = '17 dB (&#8722;3 dB)'; dx = 12; dy = -14 },
    (NotaIni $dados.e3 (Inicio $dados.e3) $VM -14 62 'end'),
    @{ tipo = 'inclinacao'; d = $dados.e1; fa = 1e4; fb = 1e5; cor = $VD; texto = 'est&#225;gio 1: &#8722;40 dB/d&#233;c'; desl = -9 },
    @{ tipo = 'inclinacao'; d = $dados.e2; fa = 3e3; fb = 2e4; cor = $RX; texto = '&#8722;80 dB/d&#233;c'; desl = -9 },
    @{ tipo = 'inclinacao'; d = $dados.e3; fa = 2e3; fb = 1.2e4; cor = $VM; texto = 'filtro: &#8722;100 dB/d&#233;c'; desl = 13 },
    @{ tipo = 'ponto'; painel = 'p'; f = $corte5; v = (Em $dados.e3 $corte5 2); cor = $VM; texto = '&#8722;226&#176; em fc'; dx = -10; dy = 14; ancora = 'end' },
    @{ tipo = 'texto'; painel = 'p'; f = 3e4; v = ((Em $dados.e1 3e4 2) + 30); cor = $VD; texto = '&#8722;180&#176; (2 polos)'; ancora = 'middle' },
    @{ tipo = 'texto'; painel = 'p'; f = 3e4; v = ((Em $dados.e2 3e4 2) + 30); cor = $RX; texto = '&#8722;360&#176; (4 polos)'; ancora = 'middle' },
    @{ tipo = 'texto'; painel = 'p'; f = 3e4; v = ((Em $dados.e3 3e4 2) - 40); cor = $VM; texto = '&#8722;450&#176; (5 polos)'; ancora = 'middle' },
    @{ tipo = 'texto'; painel = 'p'; f = 5e6; v = -100; cor = '#333'; texto = 'acima de 100 kHz: polos do ampop'; ancora = 'middle' }
)
# ---------- simulacao x teoria (quando o .DAT existe) ----------
# Cada .DAT e o Export Data do grafico FREQUENCY: primeira coluna FREQ, depois ganho em dB
# e fase de cada ponta, na ordem informada em $colunas (indice da coluna de ganho e de fase).
function Le-Dat($arq, $colGanho, $colFase) {
    $r = New-Object 'Collections.Generic.List[double[]]'; $ant = $null
    foreach ($l in (Get-Content $arq | Select-Object -Skip 1)) {
        $c = $l.Split(','); if ($c.Count -le [Math]::Max($colGanho, $colFase)) { continue }
        $ph = [double]::Parse($c[$colFase], $inv)
        if ($null -ne $ant) { while ($ph - $ant -gt 180) { $ph -= 360 }; while ($ph - $ant -lt -180) { $ph += 360 } }
        $ant = $ph
        $r.Add([double[]]@([double]::Parse($c[0], $inv), [double]::Parse($c[$colGanho], $inv), $ph))
    }
    , $r
}
$sim = @{}
$mapa = Join-Path $PSScriptRoot 'colunas_dat.ps1'   # define $colunas depois de exportar os .DAT
if (Test-Path $mapa) {
    . $mapa
    foreach ($k in $colunas.Keys) {
        $c = $colunas[$k]; $arq = Join-Path $raiz "dados/$($c.arq)"
        if (Test-Path $arq) { $sim[$k] = Le-Dat $arq $c.ganho $c.fase }
    }
}
function Par($chave, $cor, $nome) {
    if ($sim.ContainsKey($chave)) { @{ d = $sim[$chave]; cor = $cor; nome = "$nome (Proteus)" } }
    @{ d = $dados[$chave]; cor = $cor; nome = "$nome (te&#243;rico)"; tracejado = $true; fino = $true }
}
# Marcacoes dos graficos de comparacao: valores lidos nos dados do Proteus.
# Os quadrados sao os dois pontos usados na taxa de atenuacao (trecho linear da queda).
function Tx($d, $fa, $fb, [switch]$dec) { $t = Inclinacao $d $fa $fb; if ($dec) { $t = -$t }; ($t).ToString('+0.0;-0.0', $pt) }
function Gd($d, $f) { (Em $d $f 1).ToString('0.0', $pt) }
function Ph($d, $f) { (Em $d $f 2).ToString('+0.0;-0.0', $pt) }
if ($sim.ContainsKey('item1')) {
    $s1 = Corte $sim.item1 -pa; $s2 = Corte $sim.item2 -pa; $fa = $fcPA / 100; $fb = $fcPA / 10
    Bode-Svg 'bode_sim_x_teoria_itens_1_2.svg' 'Passa-alta: Proteus (cont&#237;nuo) &#215; te&#243;rico (tracejado)' @(
        (Par 'rc_pa' $CZ 'antes do ampop (RC)') + (Par 'item1' $AZ 'depois do ampop, K = 3') + (Par 'item2' $VM 'depois do ampop, K = 30')
    ) @{ gMin = -60; gMax = 40; gPasso = 20; pMin = -180; pMax = 90; pPasso = 45; legX = 400; legY = 222 } -notas @(
        @{ tipo = 'vlinha'; f = $s1[0]; texto = "fc (&#8722;3 dB) = $([Math]::Round($s1[0])) Hz" },
        @{ tipo = 'taxa'; d = $sim.rc_pa; fa = $fa; fb = $fb; cor = $CZ },
        @{ tipo = 'taxa'; d = $sim.item1; fa = $fa; fb = $fb; cor = $AZ },
        @{ tipo = 'taxa'; d = $sim.item2; fa = $fa; fb = $fb; cor = $VM },
        @{ tipo = 'texto'; painel = 'g'; f = 1.15; v = -55; cor = '#333'; texto = "$(Tx $sim.item1 $fb $fa -dec) dB/d&#233;c (de 22,6 para 2,26 Hz)" },
        (NotaIni $sim.item1 (Inicio $sim.item1 -pa) $AZ 12 16 'start'),
        @{ tipo = 'ponto'; painel = 'g'; f = $s2[0]; v = (Em $sim.item2 $s2[0] 1); cor = $VM; texto = "$(Gd $sim.item2 $s2[0]) dB"; dx = 10; dy = -10 },
        @{ tipo = 'ponto'; painel = 'g'; f = $s1[0]; v = (Em $sim.item1 $s1[0] 1); cor = $AZ; texto = "$(Gd $sim.item1 $s1[0]) dB"; dx = -10; dy = -10; ancora = 'end' },
        @{ tipo = 'ponto'; painel = 'g'; f = $s2[1]; v = (Em $sim.item2 $s2[1] 1); cor = $VM; texto = "$([Math]::Round($s2[1] / 1e3)) kHz"; dx = 10; dy = -12 },
        @{ tipo = 'ponto'; painel = 'g'; f = $s1[1]; v = (Em $sim.item1 $s1[1] 1); cor = $AZ; texto = "$(($s1[1] / 1e6).ToString('0.00', $pt)) MHz"; dx = 10; dy = -12 },
        @{ tipo = 'ponto'; painel = 'p'; f = $s1[0]; v = (Em $sim.item1 $s1[0] 2); cor = '#333'; texto = "$(Ph $sim.item1 $s1[0])&#176; em fc"; dx = 10; dy = -12 }
    )
}
if ($sim.ContainsKey('item3_tl082')) {
    $s3 = (Corte $sim.rc_pb)[0]; $sT = (Corte $sim.item3_tl082)[0]; $sL = (Corte $sim.item3_lm324)[0]
    Bode-Svg 'bode_sim_x_teoria_item_3.svg' 'Passa-baixa: Proteus (cont&#237;nuo) &#215; te&#243;rico (tracejado)' @(
        (Par 'rc_pb' $CZ 'antes do ampop (RC)') + (Par 'item3_tl082' $AZ 'depois do ampop, TL082') + (Par 'item3_lm324' $VM 'depois do ampop, LM324')
    ) @{ gMin = -120; gMax = 40; gPasso = 20; pMin = -360; pMax = 0; pPasso = 45; legX = 100; legY = 222 } -notas @(
        @{ tipo = 'vlinha'; f = $sT; texto = "fc (&#8722;3 dB) = $(($sT / 1e3).ToString('0.00', $pt)) kHz" },
        @{ tipo = 'ponto'; painel = 'g'; f = $sT; v = (Em $sim.item3_tl082 $sT 1); cor = $AZ; texto = "$(Gd $sim.item3_tl082 $sT) dB"; dx = 10; dy = -14 },
        (NotaIni $sim.item3_tl082 (Inicio $sim.item3_tl082) $AZ -12 30 'end'),
        @{ tipo = 'taxa'; d = $sim.rc_pb; fa = 1e5; fb = 1e6; cor = $CZ },
        @{ tipo = 'taxa'; d = $sim.item3_tl082; fa = 1e5; fb = 1e6; cor = $AZ },
        @{ tipo = 'taxa'; d = $sim.item3_lm324; fa = 1e5; fb = 1e6; cor = $VM },
        @{ tipo = 'texto'; painel = 'g'; f = 1.5e6; v = 24; cor = $AZ; texto = "TL082: $(Tx $sim.item3_tl082 1e5 1e6) dB/d&#233;c" },
        @{ tipo = 'texto'; painel = 'g'; f = 1.5e6; v = 15; cor = $CZ; texto = "RC: $(Tx $sim.rc_pb 1e5 1e6) dB/d&#233;c" },
        @{ tipo = 'texto'; painel = 'g'; f = 1.5e6; v = 6; cor = $VM; texto = "LM324: $(Tx $sim.item3_lm324 1e5 1e6) dB/d&#233;c" },
        @{ tipo = 'texto'; painel = 'g'; f = 1.5e6; v = 33; cor = '#333'; texto = 'taxa entre 100 kHz e 1 MHz:' },
        @{ tipo = 'ponto'; painel = 'p'; f = $sT; v = (Em $sim.item3_tl082 $sT 2); cor = $AZ; texto = "TL082: $(Ph $sim.item3_tl082 $sT)&#176;"; dx = -10; dy = -10; ancora = 'end' },
        @{ tipo = 'ponto'; painel = 'p'; f = $sL; v = (Em $sim.item3_lm324 $sL 2); cor = $VM; texto = "LM324: $(Ph $sim.item3_lm324 $sL)&#176;"; dx = 10; dy = -8 }
    )
}
if ($sim.ContainsKey('e3')) {
    $s5 = (Corte $sim.e3)[0]
    Bode-Svg 'bode_sim_x_teoria_item_4.svg' '5&#170; ordem: Proteus (cont&#237;nuo) &#215; te&#243;rico (tracejado)' @(
        (Par 'e1' $VD 'est&#225;gio 1') + (Par 'e2' $RX 'est&#225;gio 2') + (Par 'e3' $VM 'sa&#237;da')
    ) @{ gMin = -160; gMax = 40; gPasso = 40; pMin = -720; pMax = 0; pPasso = 90; legX = 100; legY = 222 } -notas @(
        @{ tipo = 'vlinha'; f = $s5; texto = "fc (&#8722;3 dB) = $([Math]::Round($s5)) Hz" },
        @{ tipo = 'ponto'; painel = 'g'; f = $s5; v = (Em $sim.e3 $s5 1); cor = $VM; texto = "$(Gd $sim.e3 $s5) dB"; dx = 12; dy = -14 },
        (NotaIni $sim.e3 (Inicio $sim.e3) $VM -14 62 'end'),
        @{ tipo = 'taxa'; d = $sim.e1; fa = 2e3; fb = 4e3; cor = $VD },
        @{ tipo = 'taxa'; d = $sim.e2; fa = 2e3; fb = 4e3; cor = $RX },
        @{ tipo = 'taxa'; d = $sim.e3; fa = 2e3; fb = 4e3; cor = $VM },
        @{ tipo = 'texto'; painel = 'g'; f = 1.5e4; v = 22; cor = $VD; texto = "est&#225;gio 1: $(Tx $sim.e1 2e3 4e3) dB/d&#233;c" },
        @{ tipo = 'texto'; painel = 'g'; f = 1.5e4; v = 11; cor = $RX; texto = "est&#225;gio 2: $(Tx $sim.e2 2e3 4e3) dB/d&#233;c" },
        @{ tipo = 'texto'; painel = 'g'; f = 1.5e4; v = 0; cor = $VM; texto = "sa&#237;da: $(Tx $sim.e3 2e3 4e3) dB/d&#233;c" },
        @{ tipo = 'texto'; painel = 'g'; f = 1.5e4; v = 33; cor = '#333'; texto = 'taxa entre 2 e 4 kHz:' },
        @{ tipo = 'ponto'; painel = 'p'; f = $s5; v = (Em $sim.e3 $s5 2); cor = $VM; texto = "$(Ph $sim.e3 $s5)&#176; em fc"; dx = -10; dy = 14; ancora = 'end' }
    )
}
# ---------- tabelas para o .md ----------
function Linha($rot, $d, $tipo, $fcNom) {
    if ($tipo -eq 'pa') {
        $g = ($d | ForEach-Object { $_[1] } | Measure-Object -Maximum).Maximum
        $cr = @(Cruzamentos $d ($g - 3.0103))
        $inc = -(Inclinacao $d ($fcNom / 100) ($fcNom / 10))
        $sup = if ($cr.Count -gt 1) { Fmt-Freq $cr[1] } else { 'n/a' }
        "| $rot | $($g.ToString('0.00', $pt)) dB | $(Fmt-Freq @(Cruzamentos $d ($g - $dBIni))[0]) | $(Fmt-Freq $cr[0]) | $((Em $d $cr[0] 1).ToString('0.00', $pt)) dB | $((Em $d $cr[0] 2).ToString('0.0', $pt)) | $($inc.ToString('0.0', $pt)) dB/dec | $sup |"
    } else {
        $g = $d[0][1]
        $cr = @(Cruzamentos $d ($g - 3.0103))
        $inc = Inclinacao $d ($fcNom * 10) ($fcNom * 100)
        $inc2 = Inclinacao $d ($fcNom * 2) ($fcNom * 4)
        "| $rot | $($g.ToString('0.00', $pt)) dB | $(Fmt-Freq @(Cruzamentos $d ($g - $dBIni))[0]) | $(Fmt-Freq $cr[0]) | $((Em $d $cr[0] 1).ToString('0.00', $pt)) dB | $((Em $d $cr[0] 2).ToString('0.0', $pt)) | $($inc.ToString('0.0', $pt)) dB/dec (10fc a 100fc); $($inc2.ToString('0.0', $pt)) (2fc a 4fc) | |"
    }
}
"fc nominais: PA $($fcPA.ToString('0.00', $pt)) Hz; PB $($fcPB.ToString('0.0', $pt)) Hz; 5a ordem $($fc5.ToString('0.0', $pt)) Hz"
"Ganhos: K1=$K1 K2=$K2 K3=$K3 | 5a ordem: $($E1.K.ToString('0.0000', $pt)) x $($E2.K.ToString('0.0000', $pt)) x $($E3.K.ToString('0.0000', $pt)) = $(($E1.K*$E2.K*$E3.K).ToString('0.000', $pt)) ($((20*[Math]::Log10($E1.K*$E2.K*$E3.K)).ToString('0.00', $pt)) dB)"
# valores exatos pelo livro (antes de arredondar para comerciais)
$wc = $PI2 * 1e3; $Kt = [Math]::Pow(10, 1/3)
foreach ($a in 1.618034, 0.618034) {
    $r1 = 2 / (($a + [Math]::Sqrt($a*$a + 4*($Kt-1) - 4)) * $C5 * $wc); $r2 = 1 / ($C5*$C5*$r1*$wc*$wc)
    "Livro, a=$a : K=$($Kt.ToString('0.0000',$pt)) C1max=$((($a*$a+4*($Kt-1))*$C5/4*1e9).ToString('0.00',$pt)) nF R1=$($r1.ToString('0',$pt)) R2=$($r2.ToString('0',$pt)) R3=$(($Kt*($r1+$r2)/($Kt-1)).ToString('0',$pt)) R4=$(($Kt*($r1+$r2)).ToString('0',$pt))"
}
"Livro, 1a ordem: R1=$((1/($wc*$C5)).ToString('0',$pt)) R2=$(($Kt/($Kt-1)/($wc*$C5)).ToString('0',$pt)) R3=$(($Kt/($wc*$C5)).ToString('0',$pt))"
foreach ($e in @{n='E1';v=$E1}, @{n='E2';v=$E2}) { $v = $e.v; $w0 = 1/($C5*[Math]::Sqrt($v.R1*$v.R2))
    "Comercial $($e.n): f0=$(($w0/$PI2).ToString('0.0',$pt)) Hz  1/Q=$((($v.R2 + $v.R1*(2-$v.K))/[Math]::Sqrt($v.R1*$v.R2)).ToString('0.0000',$pt))  K=$($v.K.ToString('0.0000',$pt))" }
"`n### Teorico"
'| Curva | Ganho na banda passante | Inicio (-1 dB) | fc (-3 dB) | Ganho em fc | Fase em fc | Taxa de atenuacao | Corte superior |'
Linha 'RC passa-alta' $dados.rc_pa 'pa' $fcPA
Linha 'Item 1' $dados.item1 'pa' $fcPA
Linha 'Item 2' $dados.item2 'pa' $fcPA
Linha 'RC passa-baixa' $dados.rc_pb 'pb' $fcPB
Linha 'Item 3 TL082' $dados.item3_tl082 'pb' $fcPB
Linha 'Item 3 LM324' $dados.item3_lm324 'pb' $fcPB
Linha '5a ordem estagio 1' $dados.e1 'pb' $fc5
Linha '5a ordem estagio 2' $dados.e2 'pb' $fc5
Linha '5a ordem saida' $dados.e3 'pb' $fc5
if ($sim.Count) {
    "`n### Proteus"
    '| Curva | Ganho na banda passante | Inicio (-1 dB) | fc (-3 dB) | Ganho em fc | Fase em fc | Taxa de atenuacao | Corte superior |'
    $tipos = @{ rc_pa = 'pa'; item1 = 'pa'; item2 = 'pa'; rc_pb = 'pb'; item3_tl082 = 'pb'; item3_lm324 = 'pb'; e1 = 'pb'; e2 = 'pb'; e3 = 'pb' }
    foreach ($k in 'rc_pa', 'item1', 'item2', 'rc_pb', 'item3_tl082', 'item3_lm324', 'e1', 'e2', 'e3') {
        if (-not $sim.ContainsKey($k)) { continue }
        $fn = if ($k -like 'e?') { $fc5 } elseif ($tipos[$k] -eq 'pa') { $fcPA } else { $fcPB }
        Linha $k $sim[$k] $tipos[$k] $fn
    }
}

# pontos da bancada do filtro de 5a ordem (Ve = 1 Vpp)
"`n### 5a ordem: previsao para a bancada (Ve = 1 Vpp)"
'| f | Ganho (V/V) | Ganho (dB) | Vs (Vpp) | Fase |'
foreach ($f in 100, 200, 500, 800, 1000, 1200, 1500, 2000, 3000) {
    $db = Em $dados.e3 $f 1; $g = [Math]::Pow(10, $db / 20)
    "| $(Fmt-Freq $f) | $($g.ToString('0.000', $pt)) | $($db.ToString('0.0', $pt)) | $($g.ToString('0.000', $pt)) | $((Em $dados.e3 $f 2).ToString('0', $pt)) |"
}
"`n### Comparacao de fase/ganho nos itens 1, 2 e 3"
'| f | item1 dB / fase | item2 dB / fase | TL082 dB / fase | LM324 dB / fase |'
foreach ($f in 10, 100, 234, 1e3, 1e4, 3e4, 1e5, 3e5, 1e6, 3e6, 1e7) {
    $c = foreach ($k in 'item1', 'item2', 'item3_tl082', 'item3_lm324') { "$((Em $dados[$k] $f 1).ToString('0.00', $pt)) / $((Em $dados[$k] $f 2).ToString('0.0', $pt))" }
    "| $(Fmt-Freq $f) | $($c -join ' | ') |"
}
# antes e depois do amplificador: no RC x saida, nos dados do Proteus
if ($sim.ContainsKey('item1')) {
    "`n### Antes x depois do ampop (Proteus): ganho dB / fase"
    '| f | RC PA | K=3 | dif | K=30 | dif |'
    foreach ($f in 2.26, 22.6, 226, 2.26e3, 1e4, 1e5, 1e6) {
        $r = $sim.rc_pa; $a = $sim.item1; $b = $sim.item2
        "| $(Fmt-Freq $f) | $((Em $r $f 1).ToString('0.00',$pt)) / $((Em $r $f 2).ToString('0.0',$pt)) | $((Em $a $f 1).ToString('0.00',$pt)) / $((Em $a $f 2).ToString('0.0',$pt)) | $(((Em $a $f 1)-(Em $r $f 1)).ToString('0.00',$pt)) / $(((Em $a $f 2)-(Em $r $f 2)).ToString('0.0',$pt)) | $((Em $b $f 1).ToString('0.00',$pt)) / $((Em $b $f 2).ToString('0.0',$pt)) | $(((Em $b $f 1)-(Em $r $f 1)).ToString('0.00',$pt)) / $(((Em $b $f 2)-(Em $r $f 2)).ToString('0.0',$pt)) |"
    }
    '| f | RC PB | TL082 | dif | LM324 | dif |'
    foreach ($f in 100, 1e3, 9.9e3, 1e5, 1e6, 1e7) {
        $r = $sim.rc_pb; $a = $sim.item3_tl082; $b = $sim.item3_lm324
        "| $(Fmt-Freq $f) | $((Em $r $f 1).ToString('0.00',$pt)) / $((Em $r $f 2).ToString('0.0',$pt)) | $((Em $a $f 1).ToString('0.00',$pt)) / $((Em $a $f 2).ToString('0.0',$pt)) | $(((Em $a $f 1)-(Em $r $f 1)).ToString('0.00',$pt)) / $(((Em $a $f 2)-(Em $r $f 2)).ToString('0.0',$pt)) | $((Em $b $f 1).ToString('0.00',$pt)) / $((Em $b $f 2).ToString('0.0',$pt)) | $(((Em $b $f 1)-(Em $r $f 1)).ToString('0.00',$pt)) / $(((Em $b $f 2)-(Em $r $f 2)).ToString('0.0',$pt)) |"
    }
}
