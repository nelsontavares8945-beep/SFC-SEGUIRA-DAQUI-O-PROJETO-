from __future__ import annotations

import re
from pathlib import Path

from playwright.sync_api import sync_playwright

HTML = Path(__file__).resolve().parents[1] / '.scratch-decode' / 'v2.3.0-weekly-candidate' / 'assets' / 'index.html'


def main() -> None:
    errors: list[str] = []
    with sync_playwright() as pw:
        browser = pw.chromium.launch(
            executable_path='/usr/bin/chromium',
            headless=True,
            args=['--no-sandbox', '--disable-dev-shm-usage', '--allow-file-access-from-files'],
        )
        page = browser.new_page(viewport={'width': 1512, 'height': 720}, device_scale_factor=1)
        page.on('pageerror', lambda err: errors.append(str(err)))
        page.goto(HTML.as_uri(), wait_until='domcontentloaded', timeout=120_000)
        page.wait_for_timeout(1200)

        page.get_by_role('button', name=re.compile('CRIAR CARREIRA')).click()
        page.get_by_role('button', name='Brasil').click()
        page.locator('[data-act="setup-next"]').click()
        page.locator('button').filter(has_text='Série A').first.click()
        page.locator('[data-act="setup-next"]').click()
        page.locator('button[data-club]').first.click()
        page.locator('#coach').fill('Treinador QA')
        page.locator('[data-act="create"]').click()
        page.wait_for_timeout(500)

        assert page.locator('.sfc-week-card').count() == 1, 'Painel semanal não apareceu na carreira nova.'
        status = page.evaluate('window.SFC26WeekCycle.status()')
        assert status and status['daysRemaining'] == 6, f'Contagem inicial inesperada: {status}'
        assert page.evaluate('validSave(S)') is True, 'A carreira com o novo campo semanal falhou na validação de save.'

        # Três sessões ocupam três dias; três dias de recuperação completam a semana.
        for expected in (1, 2, 3):
            page.locator('[data-sfc-week-action="train"]').click()
            page.wait_for_timeout(120)
            status = page.evaluate('window.SFC26WeekCycle.status()')
            assert status['trainingSessions'] == expected, f'Sessão {expected} não foi contabilizada: {status}'
        for _ in range(3):
            page.locator('[data-sfc-week-action="rest"]').click()
            page.wait_for_timeout(100)
        status = page.evaluate('window.SFC26WeekCycle.status()')
        assert status['daysRemaining'] == 0 and status['currentDate'] == status['matchDate'], f'O relógio não chegou ao dia do jogo: {status}'
        assert page.evaluate('validSave(S)') is True, 'A carreira semanal deixou de ser válida antes do jogo.'

        desktop = page.evaluate('''() => ({vw:innerWidth,docW:document.documentElement.scrollWidth,card:document.querySelector('.sfc-week-card')?.getBoundingClientRect().toJSON()})''')
        assert desktop['docW'] <= desktop['vw'], f'Overflow horizontal em 1512×720: {desktop}'
        page.set_viewport_size({'width': 740, 'height': 360})
        page.wait_for_timeout(250)
        small = page.evaluate('''() => ({vw:innerWidth,docW:document.documentElement.scrollWidth,card:document.querySelector('.sfc-week-card')?.getBoundingClientRect().toJSON()})''')
        assert small['docW'] <= small['vw'], f'Overflow horizontal em landscape menor: {small}'

        page.evaluate("S.tactic='Ofensiva'")
        page.locator('button[data-act="start"]').first.click()
        page.wait_for_timeout(1800)
        assert page.evaluate('!!S.match && S.match.replay?.version===2') is True, 'A partida não iniciou após a data marcada.'
        assert page.evaluate('validSave(S)') is True, 'A carreira falhou na validação de save depois do início da partida.'
        live = page.evaluate('''() => ({vw:innerWidth,vh:innerHeight,docW:document.documentElement.scrollWidth,board:(()=>{let x=document.querySelector('.sl-board');if(!x)return null;let r=x.getBoundingClientRect();return {x:r.x,y:r.y,w:r.width,h:r.height,rows:getComputedStyle(x).gridTemplateRows}})(),children:[...document.querySelectorAll('.sl-board > *')].map(x=>{let r=x.getBoundingClientRect();return {className:String(x.className),right:r.right,bottom:r.bottom}}),opponent:(()=>{let h=S.match?.replay?.halves?.[0]?.snapshot;if(!h)return null;let side=S.match.home===S.club?'away':'home';return h[side]&&{tactic:h[side].tactic,instructions:h[side].instructions}})()})''')
        assert live['docW'] <= live['vw'] and live['board'], f'Painel de partida sem encaixe landscape: {live}'
        assert all(x['right'] <= live['vw'] + 1 and x['bottom'] <= live['vh'] + 1 for x in live['children']), f'Conteúdo do jogo ultrapassou a tela: {live}'
        assert live['opponent']['instructions']['pressao'] == 'Baixa' and live['opponent']['instructions']['ritmo'] == 'Rápido', f'A IA não contrapôs a tática ofensiva: {live}'
        assert not errors, f'Erros JavaScript em runtime: {errors[:10]}'

        print('OK: carreira criada, 3 treinos contabilizados, 3 recuperações, jogo liberado apenas no dia marcado e save válido.')
        print('Viewport 1512×720:', desktop)
        print('Viewport 740×360:', small)
        print('Partida 740×360:', live)
        print('Erros de runtime:', len(errors))
        browser.close()


if __name__ == '__main__':
    main()
