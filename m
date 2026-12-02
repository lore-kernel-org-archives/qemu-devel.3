Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A965606A322
	for <qemu-devel@archiver.kernel.org>; Wed,  2 Dec 2026 16:34:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GWrRdju1
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYnHS-0003SE-FO; Wed, 02 Dec 2026 11:34:06 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jcfaracco@gmail.com>)
 id 1xYnHO-0003S1-Nf
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 11:34:02 -0500
Received: from mail-dl1-x122a.google.com ([2607:f8b0:4864:20::122a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <jcfaracco@gmail.com>)
 id 1xYnHL-00036n-Pb
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 11:34:01 -0500
Received: by mail-dl1-x122a.google.com with SMTP id
 a92af1059eb24-1b589050416so6798023c88.0
 for <qemu-devel@nongnu.org>; Wed, 02 Dec 2026 08:33:59 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796229238; cv=none;
 d=google.com; s=arc-20260327;
 b=qau1JnQ9Zz9DJdEPWanjMWBPFVlodpKzYGPxTn9yUB/uEVycDiQSgqoJnPJiXtNT53
 O/tHmOwiT/ttlayhWa2rU6oOemaMFcSWvOsXR4KC8mDbWSa71fQut6d7G0UDcG5twjjm
 DqOoxxsxSXOnGMHl/M/3Y3MrCcJNASNBZI1OT8ZLoZwVHPVKJHzTdoBukQRFACCZnH5A
 Tkjeik5SgMt81bdpsdSuM9K8X756UvZkRgeSiCk8jf8CD9PGbKuggFnEHUg5w5StorL6
 MxDaBf7IMiUCJFsJ9a42LXeEXNQWOIKaW7Fz/IyRVdcaLrBcPzoz1c4Zb+l/Yh5witzO
 PDew==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=zCrCR4JfLZoDiHVlW/sRxBK5RXFcmjpt9Tm1CVIITXM=;
 fh=PnYt+qEB9tAfMKoqBm2xjKOFpYyFFGPudh5cVIoieJM=;
 b=CaOIcJAHv+urO7kT0ZlWWoMxGD776a32KANz5mtEyqxLXGeYd+W7NShtqgar2cPANh
 PeTeedVZWnAJIuXxbk5S7ZDWqfJI9k7F9qtcKiQBdZVvai9Ob5ubMxHmO2tSzDPTiQyO
 611fc2M9qmsYEG3TTrz9dmzgdHCvaetxoU5KijCYF0iZpqTaPySqrNlLtLbEwnBUMyoJ
 Jcmzv/NgXgoH+d8YtGuCEuwjMQ0hsKy7iMwnEge8T0mWhm6Zo5f/crWYixV354GleeXi
 TkKwKFPbuUSxES6uP0m/L9HJ6njcvgpuAH6gQERtcmGj8chlt2VrRBnjceipnsnkX4ao
 zDjg==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796229238; x=1796834038; darn=nongnu.org;
 h=content-transfer-encoding:content-type:to:subject:message-id:date
 :from:in-reply-to:references:mime-version:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=zCrCR4JfLZoDiHVlW/sRxBK5RXFcmjpt9Tm1CVIITXM=;
 b=GWrRdju1m8YwwbJaahWz5kQ4uj2b73/QOU4e+ETF4CJ/l6ycUGQjYUmAMe3H53YwOq
 kfOyTC8ChxsOYDCjySR3cHwUrMPJ1Q4EhJ1zcX6gqMdNinsqz2acLmFHId3QIOCEXO6U
 fs8ycCXBm9pXD8qc6nDvcbpA6ZvvBWejvy6cfySkoQbnFw7pXfxMnPeFvR/+t4IYpwSi
 R42VxtFC7oSdCfvsCFpHkndSfVDJdvM4xVnIKUp2sr6QUjp1RgTJ/Xby28UeeynASaGe
 iLRqv61C//4Bh1lT1zDdU3f35vO8pGK7m5/DUCeF2b6VCwn1SG9oRKCZefSUgMUjdOgC
 jeWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796229238; x=1796834038;
 h=content-transfer-encoding:content-type:to:subject:message-id:date
 :from:in-reply-to:references:mime-version:x-gm-gg:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=zCrCR4JfLZoDiHVlW/sRxBK5RXFcmjpt9Tm1CVIITXM=;
 b=xjhkrmmvixVKDMIT5XB3NlueRBI94pLMOTiyIc3etvYcy8aRTre0zKMJNgJekNuWZb
 +Rr1g8WqmaYcdjpB9gve08xw9Ru4qfUwVd6NsaijNh/BtqZxWDzIva5G2Psl+XPMuHMB
 CNhAA3kLX9+1YYe6JrYxCE03s6xUhSugey5tL54ldfz9Y3R97eCcs4OuTTqTi4YFeFBM
 kQS4byrY/dGtD902gzz7DGnrVyRSXLvuEVGriNBJu0XTXlB/k2HEs5PKxhCNLfPnUfcG
 SUSmBZfHDq9eDAXcjhw80qohIg5m+uVEPzvjHM2Fc63CBmsBqgtsDRJQqKUyQiKOMLqU
 j72g==
X-Gm-Message-State: APuU4Z8ePrImJniTAvqBUtdBdYod4D+2+hwRpxsfQeE9ucVSyQ9inMoE
 yU+eSohVkWO23rMKvM90SoyE6Eh1ybe8oxdS0KRANEeEDMa13cMWFJYBLZI7kNJsjT/I3pHq+RB
 jvVPTGR/Xx6pG7USUUfNH3RraNvERm8WMwg==
X-Gm-Gg: AZFdTZcUyuKtKRrZgt80LflUXmGUOfp7L3KjgcnhRuUFvjcSMdCFUTKaCQHVD03ImA3
 /PLpR6TPD3Pua7birAO9bmHQ7kvJVSnRZ11CCdD8bRer1x1FP4EgrVrKzVJ/9fd5Ue07NL1RsBk
 sAu75/p3rPtT1NQpaw8KgEYbg7jyY/+FkbF7X2Y9TmPj4Gy7f9MWoG5KdhAkv2co9wqVglG+XnX
 1wwxtLGEGmN/BbFX3wsIZHuP1aaWweu2rpDhl2sSZfDEAIIYB0ovc6fUn4qy071aGTrWaAjjyg0
 uLgFZ11tiP39ahUseu72rBpZduu4YESomUR1/Qh5DE5NZfQKiS3ryH7shvqJ812gH1naycIYStz
 sznbPz3OAMgcKMJzynlNa8a5SXWeNJCrMWiDqIXrTav/xiinXwP06eQGXJGJUPToFugYA2MM=
X-Received: by 2002:a05:7022:f106:b0:1b3:afa2:2d7e with SMTP id
 a92af1059eb24-1b5567dab3cmr32817377c88.1.1796229237936; Wed, 02 Dec 2026
 08:33:57 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261202-dmg-reviewer-addition-v1-1-8681fbf7d3dc@gmail.com>
In-Reply-To: <20261202-dmg-reviewer-addition-v1-1-8681fbf7d3dc@gmail.com>
From: Julio Faracco <jcfaracco@gmail.com>
Date: Wed, 2 Dec 2026 13:33:44 -0300
X-Gm-Features: Aa3M54p6OoRkwYAbvxstkngljPp7d741kZILcF0K0ExKUE8v4ucxX7ejHAk2rP4
Message-ID: <CAENf94+19iLw84KLYpAAV=G1AGpSuyn9LGM5DRkOfFdpCzuMTA@mail.gmail.com>
Subject: Re: [PATCH] MAINTAINERS: Add self as reviewer for dmg block device
To: qemu-devel@nongnu.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2607:f8b0:4864:20::122a;
 envelope-from=jcfaracco@gmail.com; helo=mail-dl1-x122a.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-12.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Em qua., 2 de dez. de 2026 =C3=A0s 13:26, Julio Faracco
<jcfaracco@gmail.com> escreveu:
>
> Added myself as a reviewer for dmg block device.
>
> Signed-off-by: Julio Faracco <jcfaracco@gmail.com>
> ---
>  MAINTAINERS | 1 +
>  1 file changed, 1 insertion(+)
>
> diff --git a/MAINTAINERS b/MAINTAINERS
> index ad9dfc4389..9ca7e840bf 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -4491,6 +4491,7 @@ F: block/cloop.c
>
>  dmg
>  M: Stefan Hajnoczi <stefanha@redhat.com>
> +R: Julio Faracco <jcfaracco@gmail.com>
>  L: qemu-block@nongnu.org
>  S: Supported
>  F: block/dmg.c
>
> ---
> base-commit: 3c061218fcf37a98c944ecb88cff56f94f5c0a43
> change-id: 20261202-dmg-reviewer-addition-4f9cf7846275
>
> Best regards,
> --
> Julio Faracco <jcfaracco@gmail.com>
>

We should not expect a huge volume of patches in these block devices,
but when it happens I can definitely help to review.
It is also easy to find me in case of any urgency.

[Adding my personal email - not the corporate one - because it is
faster to read and respond]

