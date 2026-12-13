Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 262B9606A684
	for <qemu-devel@archiver.kernel.org>; Sun, 13 Dec 2026 10:29:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=unpredictable.fr header.i=@unpredictable.fr header.a=rsa-sha256 header.s=sig1 header.b=HiyLBMkO
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xcgp3-0000ix-TK; Sun, 13 Dec 2026 05:28:53 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mohamed@unpredictable.fr>)
 id 1xcgp0-0000in-Vc
 for qemu-devel@nongnu.org; Sun, 13 Dec 2026 05:28:51 -0500
Received: from qs-2007l-snip6-8.eps.apple.com ([2a01:b747:3006:203::79]
 helo=outbound.qs.icloud.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mohamed@unpredictable.fr>)
 id 1xcgox-0004ZS-8A
 for qemu-devel@nongnu.org; Sun, 13 Dec 2026 05:28:50 -0500
Received: from outbound.qs.icloud.com (unknown [127.0.0.2])
 by p00-icloudmta-asmtp-us-east-2d-100-percent-3 (Postfix) with ESMTPS id
 9D9B230003AC; Sun, 13 Dec 2026 10:28:36 +0000 (UTC)
X-ICL-RepId: 01a26ef2-80f1-7cd1-9586-54cb34565f7a
Dkim-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=unpredictable.fr;
 s=sig1; t=1797157719; x=1828693719;
 bh=l819D/mo1VIOluvQOPEmBk7ABbh4iuDyQkOSsYFDWiQ=;
 h=Content-Type:Mime-Version:Subject:From:Date:Message-Id:To:x-icloud-hme;
 b=HiyLBMkOMB21lzHWdzH//Z1EIHHzmQiw13+up4c+Chat/PidAsS/rn0TMeUd5GqsNIfBj1Y/Qo+FX+ywxkBPyLMwFVoVD98hIYKPO/KRjteQmg+Hm9/6k4yQTdlx1jJQEy16b04n/bXzuH1SbroagDPZZQ/JVDVxbK06aYz8Gj9NHwNejnxiCVHt5mXkZLyd0ddqB4rGOGGd+xehpYx+hMST7TzKFNTuwy4UOd2IBie0aWQWe8eZK9+J+z0nvDj9oqzaJCHZtVlco2xz2fp7ZcWOXjNGOL9d+PTMI9RUB9j8qiA/En2VZGrZtst7xaUxGj/vdWYJimZYPC51dxczbg==
mail-alias-created-date: 1752046281608
Received: from smtpclient.apple (unknown [17.57.155.37])
 by p00-icloudmta-asmtp-us-east-2d-100-percent-3 (Postfix) with ESMTPSA id
 BFBA230003A0; Sun, 13 Dec 2026 10:28:34 +0000 (UTC)
Content-Type: text/plain;
	charset=us-ascii
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: Re: [PATCH] qga-win: Add support of Windows Server 2028 in get-osinfo
 command
From: Mohamed Mediouni <mohamed@unpredictable.fr>
In-Reply-To: <20261213102254.619564-1-aagbaria@redhat.com>
Date: Sun, 13 Dec 2026 11:28:22 +0100
Cc: qemu-devel@nongnu.org,
 kkostiuk@redhat.com,
 michael.roth@amd.com
Content-Transfer-Encoding: quoted-printable
Message-Id: <84099EA2-6038-46B2-AF90-96FC2532899C@unpredictable.fr>
References: <20261213102254.619564-1-aagbaria@redhat.com>
To: Abed Agbaria <aagbaria@redhat.com>
X-Mailer: Apple Mail (2.3901.200.71.1.16)
X-Authority-Info-Out: v=2.4 cv=Lb6peTfi c=1 sm=1 tr=0 ts=6b1e7355
 cx=c_apl:c_pps:t_out a=bsP7O+dXZ5uKcj+dsLqiMw==:117
 a=bsP7O+dXZ5uKcj+dsLqiMw==:17 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=fajnDIswKVxD1YtQT70F:22 a=yaxh6YJ_awPas7vOTcGR:22
 a=20KFwNOVAAAA:8 a=KKAkSRfTAAAA:8 a=A0V6pa8Bpi6Ol2Jo2ZAA:9 a=CjuIK1q_8ugA:10
 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-ORIG-GUID: nrqmyb_AsquI3eVB71QEpwMkKLYcsUMz
X-Proofpoint-GUID: nrqmyb_AsquI3eVB71QEpwMkKLYcsUMz
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEzMDA0MCBTYWx0ZWRfX6DC93+agTUv0
 rUZiAkIxaAoDZEs21T2TGtoPnJCkriasV2glB/v5vz0apepHN2sADEqmvnulWGr6YbsfT/M3Wh2
 RR3/rvrhkB0Z6B/e9skXrmFnxINCw6DZxQhIj/B6BQly4aA/d9rI0t1qgr5y7+Gh6yI9xouPqU+
 6SXTUPfoiNFozKExSCQqXd/Vi9S5zxDTeEew3YAz5bUJ1NWTejEOYVKBerbhL1xXQkaNArRMA4L
 yxKylAFtEW3lTahsyZWqLwM2YWaV7wx9nTNZC9muqm/3z8xwB9XUCYyOpYHssFhOV6mI4hKvLmJ
 0V+EBNCBfapmZ5Kk0FAJjk1Qhz+AnmSc2CoODsq0G44okEskXXtsiv37Zy6+ww=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEzMDA0MCBTYWx0ZWRfX+SDxhHIiM436
 V1zuWXgmEhbh8HothFlha9HCfR+BS3r7BPJZSht/1l6CU0xZtkCxXfY/BNYfEdjFNR/QuA+FzZv
 ctB/tPKttroSk9m6tjFIrhbA99o3DOc=
X-JNJ: AAAAAAAB/YTzOYRwt3qlouf53k/U5TxUBFjIC3rh2+/0e1Zhz9qEYKJIpU39hYjdWSZcaL
 Vs53pK4G3Se4ouNJtr5xh/pnikBnwpgkO18gzpOrde6laT1pbt9QSOMHUmy/OANzhdXVsz
 Z/HJhgp9AtxKla1d+V0giUuzffj/EiClBlOuWRkyHEDtcxiwSGiT+x0reDNkjS97UjOka2
 VPM1B+khmxLJMY2J+URD40aDmsqGiuck5u/qnOcCWPT8emwvMtnUv773jElAfnYwcczmeA
 BHG954pJof7HA1OXTHpV4xAlLgycQZ0HlT3Ov9GZb05g0eBNy1Wc2GHa+JkkEaWUS0zzo7
 WBSqG4oqNL9qjbUB02lVXR2a/OUCZXJYAf2fkdC76kjL0T7xcOmXVYJaK73fBxO9Y04rX1
 MKcY9YwyKW3nxiN36X+w3hjL1t/GFbDcI27hXrYxNjFABwdyWqihiGFZLQmqJ9x5tMFcdK
 QgdOiUB3zXBJ32Ym0kueesQkN5TmRkO2RZi8Gntiw9lE8vcGyqRu47dqwEhtkwk8UG5nAO
 pM4EER67koLAMpTR0hsxD+Pr1dlNjKMoKlGeVzz2T75AbzQD7R2ju64oljRf9Sh+u3FJyL
 KCu8yZYrFFPzdBY/UuuVuPld3UAmb8twrL90WO7EH/DwF3BNbvzMepqXgbWtAGxitfsgbl
 sCsP1l9KUqI+a6Wak9EYTZaewi+urD6waRbESmUtV5F7SFXYK+bXvFSXsES0yealocgMsG
 qT9NrOKTqaQaBthTCxF91bPxQyB6GDqaOvZ3qRsUpyPSDGjcWacdZw8npUx8nysA9/+MSf
 lNZNyOk7TESupLwi1qYCzC+AY7Ba+Wcu8J5YEUazG0uWn9dtFgvC5Y8SkpjWZ3WvEJNyRB
 hEJL20e066fjLXppOnJn6UeChkPs+wQo1gfzgW5J7qzC2Pupa8/7FDKW1fjrcQnL9Dda6r
 fj9/cxW4LISsMCPnk9uJ+E1VXnO/7Nt1oVUE8SVOxx2Ec5G6V32BpsIy+AYDBpoJ73wmDc
 nzO0FvyaxXqk6uWQRFan+XYGtClX2Zib7MREW3MMU24f8l19y9iZt97ukQ0R1QA/OGF+hq
 yC8JGDJifFfBwjyHuAKCOw9Ma6VgjukW70oKej346yrQhG0EleKs7scflvDniBsBnnH7yJ
 w3xMstZq9Y6nJNQ068tvbcCqRh1Oiy55Nz3Sz0KicmpX4Ppu3ZMWbLYEABEMzBP8nhfVNQ
 kfYy31wu5FmrkbSW+ujw+owG/I0N4zYcNz3QWn9y+z/aL4Pu+b/7kmi2bTJ0LkEjzM0hSi
 I31YmWPqVwiL3pGjDOpJXLWmYulP/8HUgjyRiu6xQiy4+lKGgtsb1QtufhyaLXJMLU4GWB
 1Fn1zIC4mETZcEjZsUq3mr5QiNrQCk363eP6CDCNU2xvbRD/hmGJKOmbxGOMSkJknYeoIO
 Pc2aetlfo=
Received-SPF: pass client-ip=2a01:b747:3006:203::79;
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



> On 13. Dec 2026, at 11:22, Abed Agbaria <aagbaria@redhat.com> wrote:
>=20
> Windows Server 2028 reports the same version number as previous
> Windows Server releases (10.0), so it is distinguished by build
> number. The first preview branded as Windows Server 2028 is build
> 29706.
>=20
> Signed-off-by: Abed Agbaria <aagbaria@redhat.com>
Reviewed-by: Mohamed Mediouni <mohamed.mediouni@linaro.org>

> ---
> qga/commands-win32.c | 1 +
> 1 file changed, 1 insertion(+)
>=20
> diff --git a/qga/commands-win32.c b/qga/commands-win32.c
> index 2bf5581aaa..2b10b2a49c 100644
> --- a/qga/commands-win32.c
> +++ b/qga/commands-win32.c
> @@ -2112,6 +2112,7 @@ static const ga_win_10_0_t =
WIN_10_0_SERVER_VERSION_MATRIX[] =3D {
>     {17763, "Microsoft Windows Server 2019",    "2019"},
>     {20344, "Microsoft Windows Server 2022",    "2022"},
>     {26040, "Microsoft Windows Server 2025",    "2025"},
> +    {29706, "Microsoft Windows Server 2028",    "2028"},
>     { }
> };
>=20
> --=20
> 2.55.0
>=20
>=20


