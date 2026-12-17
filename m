Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56F00606A332
	for <qemu-devel@archiver.kernel.org>; Thu, 17 Dec 2026 22:23:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Y6cp1FqC
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeJss-0006Ez-8A; Thu, 17 Dec 2026 17:23:36 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xeEcs-0001Qd-U7
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 11:49:10 -0500
Received: from mail-yx1-xb134.google.com ([2607:f8b0:4864:20::b134])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xeEcd-0005jR-5L
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 11:46:35 -0500
Received: by mail-yx1-xb134.google.com with SMTP id
 956f58d0204a3-680b0717952so955074d50.0
 for <qemu-devel@nongnu.org>; Thu, 17 Dec 2026 08:45:26 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797525926; cv=none;
 d=google.com; s=arc-20260327;
 b=stRjpg20AN7IZkNbYruO+6L49/lWCi6TYTvZ70AbvE219wM7JDmoS4XpKcttZ4bsY3
 0fIkP0Q+hrLAoPBYx6RDnitQ+u+4sZXXOO7t9khXsQKVa1jY7IDWCJfZev5tAtelpjqC
 kO5s8B1Wm/o+Jd+ej79d8vZw5w3Cndv40JkeZ36xM0xC94psuGKgAh984H3t9kXXUakj
 A3NVk0klFo91eQ5CsSmOwgyjN98FyuZwnSPfV3r2H1hOObWxqzurEcJnhFWqwonW17ts
 CoBmRXTcLpKuPfvAkk27nExlsigkBucJtdY/lkkXa5ykkiS8Ss+FBZd+K2NPcoQV7HAy
 v4Pg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=yqLj3P6HoZ3Sp4SYwsPtSnbbcTELlMKrGC39CZmLzqk=;
 fh=ZN2w6ikQMvduBkK8auzg5HOzFkpw1wCkyMGEeucylcY=;
 b=fjXvm9M6PpfMffHKc3Arx1OLsChBwzZND6SNur+lf0kS00A6EexAq5EG0X4Fy78OJk
 yTQqh726Rsv63NC1sVAmzi4jViqYZSi6oax0rDofEWsniLD51S6DC/uyOQM7pa7bTHmu
 A5L+PL9VR1nnFWSZmlNaF8hq016DzwCzK6RA35GWsY9QQmCccGMJjd8z86+keJIfUI5U
 Maxdl1Iw94QtyanP890UX7JrCXJAuMX1FudU1BMRQRyZj2x2KxJcalKP0SZZul2pdFPL
 peXSXYDyuwXHCH2N7m/p1fuDLX++DSgAv3nOE6JykJkBxmwkP6BCD8I0uiYDoqMFPqbD
 DGtA==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797525926; x=1798130726; darn=nongnu.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=yqLj3P6HoZ3Sp4SYwsPtSnbbcTELlMKrGC39CZmLzqk=;
 b=Y6cp1FqCQDDMv+e+TGqg3tXUVa2zoUPkEx8ug91NiWPylwSFPCgdODtOXqCjrb1ASp
 kkcw976BLd4a/62a2mCVhFtL/tGRjW4BfVyADQg94c4EgvPBv0SqpEgNTQz9FtGD44Au
 QPigFEhcKzypBLAX0G03eNaeAdwjGb8Qq1Og0EGw8EJP+sdo7a5okGCzdblvfPVVCg3v
 wjcL7jFsYXn5AaQ/vq9Qg+U4t/n9C4R7z0JY64XK/8FY+BpYgAj9NIHgIpEgzUCdasap
 Q9bo7xxqE+vjEkcoIErnSbtAfUCw8K4hSe26PxWyrbRXPZAI6tcdjaopzZqP2xIoEAdE
 An5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797525926; x=1798130726;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=yqLj3P6HoZ3Sp4SYwsPtSnbbcTELlMKrGC39CZmLzqk=;
 b=i/CxScr/8fjlctpEmlAcY53PESLXxDGoQKRINKaAm4bfYsrh/Z7VhSsGqrkYSpiD/x
 VNbcb9zQKgEdJBHdazP6w4OqUOfHDGSAm3ycs/QPiTqD+PoXXR86NRDoQn2IZJH9WVzQ
 Mpcmxl32IJQF0blwUHm155DeSbHgsynQZDtrxuZvm46o2/ZZKl/IPQNShIbn9AT6OTNf
 b13tqHId+Gx6wtzdGj4IwePscML4BeNnzKGXJIvu2zpmm++I4j/LxlXj0IH89U06zRQc
 DiWBaI8gKfRhF95j75r1lkTm+WtMlEY0qdFB66A7kY73MZV2FHUjLkYpyaAQOKnxD/23
 +pCQ==
X-Forwarded-Encrypted: i=1;
 AL+hErEmaJb3BzYveQvsCfjsARpP1LK/uPGwWqq6s74j+ns4q9dY/UYi4dAp+XhVRDUWCys+7eUyvUoSdqMH@nongnu.org
X-Gm-Message-State: AB4q+uH5srnmILkOaWC/qJCYGRc5wPMa4FdsJtQWL1gjuUCQd8rP20ib
 j3vkydkuGbNbXOgfNm+IMRsvltHQJeC4t32PPIblVoUZgBb2FqZzQa9BiBGqqIx5vN2LqhtwtIX
 xzyLhotAEtLyK3lRNVH/TRzbw5ZHn2PoDfpdPJHUl6A==
X-Gm-Gg: AZFdTZektTYWxB5tE3eYiRy8vjDE43Xct+m8qfx5z17/iEZhQ2c9nyd4S6p7N88hUa+
 ABScfJykV3vPrYaL+h6k2owt7hJ+o4XysnJ0608XSN94uYSI8/a5/DtaDTTyPuBJgvgnmucILsT
 nuxyrx1olFn0hkMLGQ/IAuWnvAySkFB7QHFBeXMv1RL6Vt4R3PZqZRPu+Tod2Xab1ucDabP8VVG
 nS0DzEz8KzrflpOHSRJ/ZL9RZ0oqUUPK5KbbdFsWGifqq3Nb3t4SdmgRq5qXwm22dLR6FnDtUR5
 ki78qo+fMMYK1HlMUtK1OmQYn8ZOVrws7GtA/YDxPqsi+Q6sAFFp+DLI1SEZi0oF+qp9pUEs9FL
 lby5cO9V28uH9hxAlOK6gMUv08wk0DgMokX3nu2rNpgA4wS+W7sKcvqan3P84ZGpKeWfiDOTtDr
 pk+DkYOUa58xXKta/FcPgZwgoB+5iKJcQ7WxWw+bht/w==
X-Received: by 2002:a05:690e:12cd:b0:67d:c1a6:1d25 with SMTP id
 956f58d0204a3-680bd5c3466mr803316d50.116.1797525925764; Thu, 17 Dec 2026
 08:45:25 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261215034315.2845346-1-tangtao1634@phytium.com.cn>
 <ba46ad7c-4fc5-4325-9bb2-95b5fcb6836a@redhat.com>
In-Reply-To: <ba46ad7c-4fc5-4325-9bb2-95b5fcb6836a@redhat.com>
From: Peter Maydell <peter.maydell@linaro.org>
Date: Thu, 17 Dec 2026 16:45:14 +0000
X-Gm-Features: Aa3M54oox3ct4bbkJlVVQ5gnSGxM_d_4Nig6NAG2XEcVgQGTO1Pjwwjw6gNjAVw
Message-ID: <CAFEAcA80T7_gag5seKSZ_pJpdf241L5ZuGp2XjOcjTHroxR-2A@mail.gmail.com>
Subject: Re: [PATCH 0/6] hw/arm/smmuv3: Fix CMD_ATC_INV and register accesses
To: Eric Auger <eauger@redhat.com>
Cc: Tao Tang <tangtao1634@phytium.com.cn>, Eric Auger <eric.auger@redhat.com>, 
 qemu-devel@nongnu.org, qemu-arm@nongnu.org, 
 =?UTF-8?Q?Philippe_Mathieu=2DDaud=C3=A9?= <philmd@oss.qualcomm.com>, 
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 Mostafa Saleh <smostafa@google.com>, 
 Chao Liu <chao.liu@processmission.com>, Chen Baozi <chenbaozi@phytium.com.cn>, 
 Jim MacArthur <jim.macarthur@linaro.org>
Content-Type: text/plain; charset="UTF-8"
Received-SPF: pass client-ip=2607:f8b0:4864:20::b134;
 envelope-from=peter.maydell@linaro.org; helo=mail-yx1-xb134.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=unavailable autolearn_force=no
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
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 15 Dec 2026 at 18:02, Eric Auger <eauger@redhat.com> wrote:
>
> Hi Peter,
>
> On 12/15/26 4:43 AM, Tao Tang wrote:
> > Hi all,
> >
> > I've split patches 20-25 out of the v6 Secure SMMUv3 series [1].
> > These changes apply to the existing SMMUv3 model and can be merged
> > independently. I've kept all changes related to Secure state in the
> > Secure SMMUv3 series.
> >
> > The first patch fixes the checks for CMD_ATC_INV. The remaining patches
> > handle MSI configuration registers when MSI is unsupported and guard
> > writes to CR2, the stream table registers and the queue registers.
> >
> > I'll send v7 of the Secure SMMUv3 series on top of these patches.
> > GitLab CI passed on the full v7 branch, including these six patches [2].
>
> This prerequisite series of fixes have collected reviews. Please consider pulling it.



Applied to target-arm.next; thanks to everybody who reviewed.

-- PMM

