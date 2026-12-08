Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E4CC606A31D
	for <qemu-devel@archiver.kernel.org>; Tue,  8 Dec 2026 02:19:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tenstorrent.com header.i=@tenstorrent.com header.a=rsa-sha256 header.s=google header.b=VGhD9+o3
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xakmD-0005xj-Ru; Mon, 07 Dec 2026 21:17:58 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <asrinivasan@tenstorrent.com>)
 id 1xakm8-0005x5-MQ
 for qemu-devel@nongnu.org; Mon, 07 Dec 2026 21:17:54 -0500
Received: from mail-yx1-xb12d.google.com ([2607:f8b0:4864:20::b12d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <asrinivasan@tenstorrent.com>)
 id 1xakm5-0002Mc-22
 for qemu-devel@nongnu.org; Mon, 07 Dec 2026 21:17:52 -0500
Received: by mail-yx1-xb12d.google.com with SMTP id
 956f58d0204a3-6798eb0d190so3021535d50.3
 for <qemu-devel@nongnu.org>; Mon, 07 Dec 2026 18:17:47 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796696266; cv=none;
 d=google.com; s=arc-20260327;
 b=QU0RrOBWsg4qSjarWvETMf20hpuVMXI5yQ8HvkGzdztsPfL3CTmosSvGXxAtVafqs5
 QEEfiyeWhI2HwwL4iF/p7UHpnSLjGniUwxe3sJTROlxV+nvO4KmZR2Yg8UEkuWRhZsTh
 GWK8Wkafuga4/fIKsrys9IxiQ1PJrgZ9A+wBHzRa5Nkr+L8TY24iD1Zu2eCn71eC6JiG
 UOrPvPCBz8C2twnx1KptxJlqLsDOOH7059iAXDCSqi/GHV77lh8y84+04EvTOJrz0HEz
 Sm1JxYWsj2CmAopa8NapWenuPoMZrqHPIwQha6s1+2gTWyk9QRlCKtwyMcfsL39Mon83
 tH6w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=lH0PLyjpd+5kDJorhxA0cswnomNV71I0lvq+kOrND4M=;
 fh=TnPXzdcyKux1bCaQkUxg+iT6me9KLMwj8HalxKiAA4o=;
 b=fYsKrrv91alTLnrNMdWj9OVmXj9BtXzHDb4JbuvWeh0wfHPXISTPiIUw8qInEYfCdf
 7UYGjRvqK5w+zNyvgXkaLuaw3BFQ6iOS/H7Yv/QXtlxhuKx959SF9NOwgwIn3Ou6B2MC
 8s0khkxp1VpKmJrbRXIrrSHRhFc8dSOkU9BWFBSTkCfCXtcTNUZcrf8eb9nyRtkd5Pm/
 j+MO7w73fkkTXBvbCDZsBX2TEz90xXPW6oqhcDnDrjFyQkb9N5n1E9WmcYwxtSaQ/TeC
 f3uK33Ro8Jh8CKbLhJcdIS/pZUWCWecjMZUgQBGrHKeAb9re7oy3Bl9zcFHgXdYx8Jw+
 p2MA==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=tenstorrent.com; s=google; t=1796696266; x=1797301066; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=lH0PLyjpd+5kDJorhxA0cswnomNV71I0lvq+kOrND4M=;
 b=VGhD9+o37buLGsmp1bbcEoI5dPjsLg+e3krNJU9/IPAcOZ5Mlh+BfGySxayAbH3mGv
 Rl8JnEYOQWwU8jsqez4hw87GMUhaItnXX7bOQhMruG1DIzJ4DfCIspLOoGsm8O39MyFO
 eHkj00ftk/8CugHwBkjWEeJAJEq3kGauks10rQWuSLSh4jMavokkgUZpn2j4IE99CkBI
 xxDNxBvJEKQJKKFqY9MIE4lhEZD2d5rAb6NHoOLz+hYOwRelJxdtoBM1prqVdQJZjQAc
 HdmqrbKR7Gb+R5pvXbP48Y2EL2aO5WxsMXFWSEh2DAfSYYi6D5wD7hfaApZLOxj+Idcd
 yMCQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796696266; x=1797301066;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=lH0PLyjpd+5kDJorhxA0cswnomNV71I0lvq+kOrND4M=;
 b=gtmzm1Zkg5MCEYv9EbyPfgZZ9ah9Gs2yNaP2GI3TdEaes6g3itRZBTOIjYSBTYOJyH
 +rDfDjcV9R7sbStjaLx0H4BnGDuwyyMUWt+H1hIIFq2BlnTrggmvpZB4xKjLyiXRmgx1
 BN5+vTw3s4WXTe0n/g+MC84b5IcpTGVExS0OY9Xtl2s3myv1YCOMNQvpGUmDTS1Nj14R
 g5RpJ1MY+QownDFom3d7baaWHFYJVoUs52go0ucDMrDOA52xuHoYthXS81F16p2g/QWw
 45+8kpEHEaeqd5g6/3MEUewbvU0UNobiaYbkpv5m6s0YSjAhq7IPswX7p3OxfBFnZffI
 ZGzw==
X-Forwarded-Encrypted: i=1;
 AL+hErFhK3R0EGSs0M1UfOUgNllfzctXylbBY1Z3NB6dosad22zjlkHuxDp3cAGHQrQA9fMVuhZdNFWyipv4@nongnu.org
X-Gm-Message-State: AB4q+uF2BrqE6UzJC0tDoXyhrPalFW27xROZmF0dt7PBXu4wpjpZWKp8
 vopi/2xMAXAfaF0jpUSJYZurzlGDa4y758yHKMAnIXwOM6VBkXXiDEx0pnrFrVyFmVDzjSq8Afh
 OLdWfsKWo4yjInf0Ed9K+dx60DB9ZDfC6hDxbkmQvcw==
X-Gm-Gg: AZFdTZfm9SvNS9cyXLP71DAlbYxgJvXkdZCxQs/D8J1YE3FK+V7rWpLvMLqbCpYEfq5
 nArr3C+0Y/Xu26NEm1LeTsgEUe0iluoVNWxDT62ulqX2a6M0u7+avXwHHLbMZaxGhc+x+gFHbss
 k4qMC/IqPRhENo/taC0hpUbBEC+Rce9NsWuINo8VszmfvjKO2O9esW8vz9eRsWH2vQtZ79DwxeC
 iiIiR9eR60qrLomKLZffTLjbof1iVzO9lj8MmkiDRvq/bdop5343sjGCbNuDATGJL9GOi94s8zI
 eEVPNY+tR3n8He1L72d7xeAcRbYsz8mTK1wasn3IQH4d44PIM/Ac+s+Ba0Y590jI6//jfISLjBG
 zIg7IERQdAuGBIa1ZaWdrm8fSNPtPHatdg47uuuPwDgVENkmDU8wTTiHGYBenUC3C8U5WnITrKK
 070AQk1k1H3Xs/E5lZknuSnAjaKg==
X-Received: by 2002:a05:690e:43c3:b0:67d:bd3b:1e7f with SMTP id
 956f58d0204a3-67f72485b9dmr3480328d50.109.1796696266300; Mon, 07 Dec 2026
 18:17:46 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261205163305.1623319-1-bin.meng@processmission.com>
 <ee135b8e-c81f-4df1-894d-cd4bb231e307@kaod.org>
 <CAEUhbmWKYH+d9C-wowXCHKMJM9NKz0qQX=EaPWAe_Hng_n5e7A@mail.gmail.com>
In-Reply-To: <CAEUhbmWKYH+d9C-wowXCHKMJM9NKz0qQX=EaPWAe_Hng_n5e7A@mail.gmail.com>
From: Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>
Date: Mon, 7 Dec 2026 20:17:35 -0600
X-Gm-Features: Aa3M54qr7ouCdUNQx3fmk9AJBQ7iOABcBWMJ3FfojmmjrAV16Nr15TR5iuvR7XU
Message-ID: <CAEev2e9rUFY=3cb1Tn6qc+qGGUJEwYdEUE_xrvO1ThvP3TYEzA@mail.gmail.com>
Subject: Re: [PATCH 00/10] hw/block: m25p80: Fix program and erase boundaries
To: Bin Meng <bmeng.cn@gmail.com>, Alistair Francis <alistair@alistair23.me>
Cc: =?UTF-8?Q?C=C3=A9dric_Le_Goater?= <clg@kaod.org>, 
 Bin Meng <bin.meng@processmission.com>, QEMU <qemu-devel@nongnu.org>, 
 Fabiano Rosas <farosas@suse.de>, Hanna Reitz <hreitz@redhat.com>, 
 Jamin Lin <jamin_lin@aspeedtech.com>, Kane Chen <kane_chen@aspeedtech.com>, 
 Kevin Wolf <kwolf@redhat.com>, Laurent Vivier <lvivier@redhat.com>, 
 Paolo Bonzini <pbonzini@redhat.com>, Peter Maydell <peter.maydell@linaro.org>,
 qemu-arm@nongnu.org, qemu-block@nongnu.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2607:f8b0:4864:20::b12d;
 envelope-from=asrinivasan@tenstorrent.com; helo=mail-yx1-xb12d.google.com
X-Spam_score_int: -19
X-Spam_score: -2.0
X-Spam_bar: --
X-Spam_report: (-2.0 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_DNSWL_NONE=-0.0001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=unavailable autolearn_force=no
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
X-Spam-Status: No, score=-9.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Alistair,

On Mon, Dec 7, 2026 at 7:12=E2=80=AFPM Bin Meng <bmeng.cn@gmail.com> wrote:
>
> Hi C=C3=A9dric,
>
> On Tue, Dec 8, 2026 at 1:44=E2=80=AFAM C=C3=A9dric Le Goater <clg@kaod.or=
g> wrote:
> >
> > Hello Bin,
> >
> > On 12/5/26 17:32, Bin Meng wrote:
> > >
> > > This series corrects fixed and configurable programming page sizes.
> > > It also wraps page-program writes within the selected page and aligns
> > > erase addresses to the containing erase unit.
> > >
> > > Qtests cover programming geometries, page wrapping, SST AAI, four-byt=
e
> > > addressing, and unaligned erases.
> > >
> > >
> > > Bin Meng (10):
> > >    hw/block: m25p80: Use 512-byte pages for fixed-page Spansion parts
> > >    hw/block: m25p80: Correct AT25 EEPROM page sizes
> > >    hw/block: m25p80: Limit Byte Program commands to one byte
> > >    hw/block: m25p80: Derive FS-S page sizes from reset configuration
> > >    tests/qtest: Cover m25p80 programming geometries
> > >    tests/qtest: Cover SST AAI word programming
> > >    hw/block: m25p80: Wrap page program writes within the page
> > >    tests/qtest: Exercise flash page-program wrapping
> > >    hw/block: m25p80: Align erase addresses to the erase unit
> > >    tests/qtest: Check unaligned flash sector erases
> > >
> > >   tests/qtest/aspeed-smc-utils.h |   4 ++
> > >   hw/block/m25p80.c              |  76 ++++++++++++++------
> > >   tests/qtest/aspeed-smc-utils.c | 123 ++++++++++++++++++++++++++++++=
+--
> > >   tests/qtest/aspeed_smc-test.c  |  59 ++++++++++++++++
> > >   4 files changed, 238 insertions(+), 24 deletions(-)
> > >
> > > ---
> > > base-commit: 1774f2209b91274da1b83294a08ae1ab08995cd6
> > > branch: m25p80
> > >
> >
> > Anirudh contributed a new series clearing WEL. See [1].
> >
> > In patch 3, doing :
> >
> >     s->state =3D STATE_IGNORING_DATA
> >
> > introduces a regression, on top of [1], for AT26F004 and the SST25VF/WF
> > family (1 byte program). The fix would be :
> >
> > @@ -1625,7 +1625,8 @@ static int m25p80_cs(SSIPeripheral *ss,
> >               complete_collecting_data(s);
> >           }
> >           /* Deassert WEL at the end of a non-AAI page program */
> > -        if (s->state =3D=3D STATE_PAGE_PROGRAM && !s->aai_enable) {
> > +        if ((s->state =3D=3D STATE_PAGE_PROGRAM ||
> > +             s->state =3D=3D STATE_IGNORING_DATA) && !s->aai_enable) {
> >               s->write_enable =3D false;
> >           }
> >
> > How should we proceed ? May be you could include Anirudh's series and
> > fold the fix into patch 3 to avoid a follow-up ?
> >
>
> Sure, I will include Anirudh's series in v2. Thanks for the review and te=
st.

I know that you picked up v1 of my series and added it your for-next
branch. Could you please drop it, since it'll now come along with
Bin's series.

>
> > Thanks,
> >
> > [1] https://lore.kernel.org/qemu-devel/20261128-m25p80_write_enable_fix=
-v3-0-3868feabf9a8@oss.tenstorrent.com/
> >
>
> Regards,
> Bin

