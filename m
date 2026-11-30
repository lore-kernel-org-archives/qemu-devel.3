Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1EAF8606A31C
	for <qemu-devel@archiver.kernel.org>; Mon, 30 Nov 2026 00:04:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=unpredictable.fr header.i=@unpredictable.fr header.a=rsa-sha256 header.s=sig1 header.b=g9ODQttr
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xXosT-0004wk-52; Sun, 29 Nov 2026 19:04:17 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mohamed@unpredictable.fr>)
 id 1xXosN-0004v5-PU
 for qemu-devel@nongnu.org; Sun, 29 Nov 2026 19:04:12 -0500
Received: from qs-2002k-snip6-3.eps.apple.com ([2a01:b747:3006:207::6a]
 helo=outbound.qs.icloud.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mohamed@unpredictable.fr>)
 id 1xXosM-00053E-8D
 for qemu-devel@nongnu.org; Sun, 29 Nov 2026 19:04:11 -0500
Received: from outbound.qs.icloud.com (unknown [127.0.0.2])
 by p00-icloudmta-asmtp-us-east-2d-100-percent-1 (Postfix) with ESMTPS id
 676F81800188
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 00:04:02 +0000 (UTC)
X-ICL-RepId: 01a229c4-0974-7740-ba89-9ea41d3ea00b
Dkim-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=unpredictable.fr;
 s=sig1; t=1795997045; x=1827533045;
 bh=pOXlLwmlAKkQqhP0UAKd89ElziopAsFpquQCZRh1Ovg=;
 h=From:Content-Type:Mime-Version:Subject:Date:To:Message-Id:x-icloud-hme;
 b=g9ODQttrnY4WbKd0zubC0Q1N1xUONyrczIjuMrYah0sxIgW5lspRDg7AI356HDPkGhuwtd4pL8k8rxP418iBzzEICXjgWVozeBr1Jrf3wWN/hRVWh/ILnTVVb1TB66fzytuGmg0QzT6hiMN187E5ldTXbAFSlM1tUAUMr9Xmlhnsi9CnlEwSdQScAkOSVqjnSWg8uyO2q6nFfrZR+GANmLXe1NgS4PklnIuhLgbMQ1/8X3tywym7+wszaLORBSY1qOw7xAWd9biGSr8iMJ1+yAfIhUTiPcu86ZgadfC6r3AeTu3cS5spPJJATRRQlRh/UBEFUT5tVa1hUV7oZefP3w==
mail-alias-created-date: 1752046281608
Received: from smtpclient.apple (unknown [17.57.155.37])
 by p00-icloudmta-asmtp-us-east-2d-100-percent-1 (Postfix) with ESMTPSA id
 D77A518001DF
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 00:04:01 +0000 (UTC)
From: Mohamed Mediouni <mohamed@unpredictable.fr>
Content-Type: text/plain;
	charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: Re: [PATCH 0/2] whpx: i386: fixes for QEMU 11.2-rc2
Date: Mon, 30 Nov 2026 01:03:49 +0100
References: <20261125150952.48332-1-mohamed@unpredictable.fr>
To: qemu-devel@nongnu.org
In-Reply-To: <20261125150952.48332-1-mohamed@unpredictable.fr>
Message-Id: <6ADFB863-3910-4FC5-80F3-ED54623F1F0B@unpredictable.fr>
X-Mailer: Apple Mail (2.3901.200.71.1.16)
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTI5MDA5NSBTYWx0ZWRfX0GXnni+4g0H+
 t8eF2cXbODFzKOvZ9I5HSBbUIKd2pnI4d8HVGM/NwohaegFpvpiKwEEe8yjtekO1EwCqTq+h+JE
 yNvR+InbcjPciM1LW0HfR1lSahHT8eI=
X-Proofpoint-GUID: KDUABfa-fPPX3V3WkvnUiWw55RbWp170
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTI5MDA5NSBTYWx0ZWRfX8cyHkciS2iDv
 ah9krNYxGn0zt86fpopc6qE+JRSz8/jM9WON88C6QXGmx9OJPMhtruVuLEcPHbcjA4AC15IKvj0
 D67RHr4nKZF7ZvYWQ6DUV5Gw30PVL+4NYendZci60TArpEWibBDvO+McIXjQUJ25LureRDNzi8O
 8K2tvvYcTlDWl3E57I8bbUxT093edNndugy1/RrJ1cFr8HQDbVD9rl+WbP30ywlTNmjjmOPKrdT
 cUcfEZnXKx4WghCI4ewU1so9T6GHer4llaPdXZL+m61k+56IHiEGh1mwVtr38Z6LnJEvXt7qGlD
 nb44uKzEVFdobpCo9gXnjygXH2sc0gWBnhADkwm9JIniVisWZZEdRXx+/Zv8Z4=
X-Authority-Info-Out: v=2.4 cv=Wqu+otfv c=1 sm=1 tr=0 ts=6b0cbd73
 cx=c_apl:c_pps:t_out a=bsP7O+dXZ5uKcj+dsLqiMw==:117
 a=bsP7O+dXZ5uKcj+dsLqiMw==:17 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=AZoGnDOZhPiq548KR6q9:22 a=6pjilUagrR-x8BKHJBT4:22
 a=70SdiMi4TTzDBwkAH9QA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: KDUABfa-fPPX3V3WkvnUiWw55RbWp170
X-JNJ: AAAAAAAB4RwkwrsviTSr6vhMmEjCXU/zPuBBhGtbwrNmXP3z6qoJbV51Oc+9rNmDeeVGzA
 maDiQDEZZpblofHlu0XAGiPGmvABmZ04ZXZkUIUFUEHydlJjOA+GbqNxotB3rM+pg36AjD
 bZjsKXBrtr6xqOAp3r6/zUlF1VyuUZqz/SJx+0pA6KVbjEdC/8cjduGUYr/pOeUG4ceG3H
 XPB+jvdQuIIwwvF08muRXBXxnHpjlmXBesv2W2x80yn0d/JtyNYijTlXqEsVjZElJzEItG
 Uz5YHyELv5/WBNdTHpdv97LfEMOpDu6Fo+DVNKowZGFCrqoNAkUrp0npxKpi3LOlOh8C1x
 1uUBr9jAi4X3z3yh7hSdAh1ZTJPQxqJsQ4Be+tVpsh5kaw8d4rBqos3E1SLjmz/JgMtfWT
 P02FLyOuIJal/Mo3HrgX5GBklW7kZ1w2WMVnBk50H/OwxrpYEUrwqJ+THCAR0Oe+KTNDsr
 aO4WEQDAyL0eOciw0/pBwDyE+YZ2sTyqRjxnWeUkU71rWnXCZMVOx+1OTHuf72PVdGRKXh
 djTZL0Zj7X4lvxblhbwY02+4AB4rN4fZihfp5Am8oSrNNrqO5DcGn2C8LhMqb7GAYodTmQ
 ZMBHNo91ieaNoVIRzAnfCSVARlKfvwxe7tHvkiufqLJ2N37jJzKIaCQC35n1kAJGYu4pg8
 +HDYufX3mq9ylx7LZ++LdNmebqW/G0NabedMETHfsLBrRYDQ2pee+jeyig/LoyLhVYZ8yZ
 JGiCtUCQTzuCkT5qu469SfU5vlJa6FCgUIYSmK+pZh7ZJLPolApabBrkRzN5CR0E4v8YWg
 zr4fywXeZQr5ADM/I68Un6Fw44i5DXZ9j3L3tIWQBjwWCyxc7xQj+sYMwdDypWUrZIW/pR
 fSAU17urJJmSW3eXkMF6zSBTnsMivIqp+WFnnc9f75vZOOXBXOYw9uwlSvyaSUAq+vvCgN
 ToegUBjlCTfqxbsQlfYiPRfx+NyTZxR5ytJ1HXUmENBiMXIvjtu1zjxzInVfKkSam/1LGJ
 iYyAsSq6n6CjGYFat/oQhzC3KxQAmRJKWTFLXdKSK/uIFIxMkfR8xmBs42EjskCoziDS5a
 enKR6XnuraFAvLeYLQtqmUpU9u/RixP9qYR/mrOKMMEUDzIfOL5dkPx89QvOpW1M15KMWs
 v+kk2gmToAo6Zthp1yVSMT+76uxUGfrotqk2LPOlLBxKoafEJVNVatmUnh63JSMw2rc0Om
 dYTusPNksvvJ1tpIn5O90la3uQFsjx+MFtfVP9to1tgl5jUCdgl7Vj/KcfFxbBL4qeNmDd
 AYYhrIaJyE36l34kGVr2YGiEilzn93LX2kf7SumKPIm1fFziB8SirXupx+4fOYjQ6ls75Z
 GjSVYWsOFR663UfEX0l4oatEIL3YFyTigzcUe7tV
Received-SPF: pass client-ip=2a01:b747:3006:207::6a;
 envelope-from=mohamed@unpredictable.fr; helo=outbound.qs.icloud.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, SPF_HELO_PASS=-0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-BeenThere: qemu-devel@nongnu.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: qemu development <qemu-devel.nongnu.org>
List-Archive: <https://lists.nongnu.org/archive/html/qemu-devel>
List-Post: <mailto:qemu-devel@nongnu.org>
List-Help: <mailto:qemu-devel-request@nongnu.org?subject=help>
List-Subscribe: <https://lists.nongnu.org/mailman/listinfo/qemu-devel>,
 <mailto:qemu-devel-request@nongnu.org?subject=subscribe>
Sender: qemu-devel-bounces+qemu-devel=archiver.kernel.org@nongnu.org
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


Hi,

Bumping this one=E2=80=A6

> On 25. Nov 2026, at 16:09, Mohamed Mediouni <mohamed@unpredictable.fr> =
wrote:
>=20
> These need a review and should be there before release.
>=20
> Mohamed Mediouni (2):
>  whpx: i386: only do partition reset when exposed
>  whpx: i386: make nested virtualisation init failure non-fatal
>=20
> target/i386/whpx/whpx-all.c | 7 +++----
> 1 file changed, 3 insertions(+), 4 deletions(-)
>=20
> --=20
> 2.54.0 (Apple Git-157)
>=20
>=20


