Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F8B4606A32F
	for <qemu-devel@archiver.kernel.org>; Sun, 20 Dec 2026 00:56:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Fqwyjd+/
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xf5Dt-0000Pk-Jb; Sat, 19 Dec 2026 19:56:25 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <flamboyant.h.01@gmail.com>)
 id 1xf5Dd-0000Ou-CC
 for qemu-devel@nongnu.org; Sat, 19 Dec 2026 19:56:10 -0500
Received: from mail-yx1-xb134.google.com ([2607:f8b0:4864:20::b134])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <flamboyant.h.01@gmail.com>)
 id 1xf5Da-0003mI-RL
 for qemu-devel@nongnu.org; Sat, 19 Dec 2026 19:56:09 -0500
Received: by mail-yx1-xb134.google.com with SMTP id
 956f58d0204a3-680b1c496b6so3084806d50.1
 for <qemu-devel@nongnu.org>; Sat, 19 Dec 2026 16:56:04 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797728164; cv=none;
 d=google.com; s=arc-20260327;
 b=lf18uuDqGKH0A4z4FyBnOFL0ROAP1mJy6BfNOTzZNQr/oGc2IYHYyUHGS1kYXoYLcx
 w7yP3UfK2Kp+uSf6m8LiMJQL/EGdud4+5h8UWyy1oUx3zt234shN4pPRrW1j7+GndTiy
 oqJgb2Hi5tHW73i41zKeePSp9iQrWvzgNheEn6/RcjyBjkFgW5n5buVEnCBiDnoaXYUr
 vdmb+JhLLZIG0QS2qpQauzDOShecb1fzGZ+zxz+lu9Eo9FG5o/wkfkHLN/T4oXYj8ym4
 PeVjc5FO28MPw4wIOIf2STUZcNIwVsdwgnz5ObSweRNe4s2NB+vlaFZw3Yr1vKPOX0Wk
 Tapg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=1MxZjCSEHqpW0INfSMq/ps/OR2ugjiZXLI6ceDIugZI=;
 fh=kJsXTNSQzehH1hihUjHhiuD/uXmTTRsuzwdr6QNVfG4=;
 b=LNiFA5TUz5xkqPLowCUF6/bXRPwM1J3ZBgid1u6uRg5sJjczROYnVuYuLEgwQwmU28
 /Uog+yH7g6OF2A7tNcMCA4tNjtiwUbd6eQRUI/YqUjAzhkR+P0J15VaF/bVRw0TZ15hF
 HbC3RHwTKmnPAHPU25znUIOrXXbjkCNCTgvXuKHtwIyN+ZVzkHYIE2VuxRWxLiZg/86p
 yMQHRyKED8Mvu8bt2pOfZe3PPZK2DfjEJmJ466GWgSbW7dWyq8MFGdlEDKDoRLTy/bFS
 SUBf/t2QOlQTPbJzHlPqAtOHHtb9FgH+6istfXuogJSzKXlaMWU8Vni/H4YxY9pzxZ8A
 mWTQ==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797728164; x=1798332964; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=1MxZjCSEHqpW0INfSMq/ps/OR2ugjiZXLI6ceDIugZI=;
 b=Fqwyjd+/7Q4pVbcamiIrC/wcBID9QjnWBpsWR7maJO/sTPCUidYT/lEuZT365LosQw
 RJCkKjxmQdSMFNeo0zRuxA0blAMRdAAL+xAuLwF2WNdoOlRtnNyCWtc5LCQsAwmhgo7U
 a5O/P2OPpKUo2ckueoC/Jv3M6dwkRQMBnxFtt6VGmU31IQfEP7ojhONhnvN3oSOjwsa+
 ZEa3P+c7Z9tHr+Rzc/nsAk40P6WQgIpmltLUV0e03NME/OfiQaVAGax3vhM+LSzv4ABV
 dkbP3VyRSuv5dQVViWB89PPtI9WgrqeX8aQbmRWW2XWwdSdXsLzpimoG/jjC/KWkaL78
 2y7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797728164; x=1798332964;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=1MxZjCSEHqpW0INfSMq/ps/OR2ugjiZXLI6ceDIugZI=;
 b=AdxkTu1s+VnrJzjhoRSGIe/CEbm/feV+TGI0ivAExWTxIDKRoreIzhTEJkBR1R5I/O
 99/t+vjqW6ZCXAJWKyfFvna6BY2BiAQhDEyyaW3GhPK/xKhD6Pb5Y5eqW2UnQSKIxdIz
 k/j5WMGvE8IEw1mJOByw+r56LW0bjAupHWOMIOQ63p75DV8NqZbigcUVwLGbgBBYgjK4
 QqDUGzGS6HdL4r0FlVPmJcRNcY+Lav5xuCYmPAiy8ZvzoQxW/X7FtQtqK/1+xbklIn4Z
 qkXxr5j+PLvuUAYnpmWD07iXorzFVZ9EYPaGRxYkI4fF9PoEr+JoyvABNhAwrnVeNFCA
 11ZQ==
X-Gm-Message-State: AB4q+uHKZOVTkl/kMU9UT81kJzAmWzxrZRvMvHDlpC6tAYI+UvCdHcYQ
 QwLUmYzBPt1LsJSnhsIapkLvJIcC4ss+z84OpB4jq7wpPcQJBk6HDnbyz6zuZ/rF+DlFJUEBPL9
 NXRLdmIGTMdAXL9Fi2ZAc/aTgSZui1FQ=
X-Gm-Gg: AZFdTZdns+0J/V7wMD0TA4PXBgXePCUZDSHJSDxqvQzh64wgpJkZK15EbeInDl+1Ujm
 VXuse+xLAgxAmg0PTiyvu/Lc5/6+O8vZEx5HEXk1BPywHDLQIjNduW2MyRGZEiB928t0pLKBnLf
 /B9ydYejfGAHH1bqHog+DQ8AbMoK4lEanHW8i2HRSbbnCy0aMVbaxyg694bmnRc6UFkpfdcHUqO
 kYPL9vE6SDwroSH891cMgUOgN4RhiF0oGMHXFmnNvsSVknkCNuRbVnEu7fJtQc6SgdLzciANotS
 +A4rugWV05YkV1lvTUDKQDomEWAylTqQ4klGqruERKfiO3SCYgFVKUcTh19EM36bFSzCSTjO314
 FJYC7hBZNK9cFTh7XkFfkq7ADudWciIEwfcIzqV5/wYQSn73f4uiXApBj4r0=
X-Received: by 2002:a05:690e:4887:10b0:67d:e9c9:8dea with SMTP id
 956f58d0204a3-681d9f4bf4cmr566711d50.66.1797728163840; Sat, 19 Dec 2026
 16:56:03 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20260813135717.2758-1-flamboyant.h.01@gmail.com>
 <179734110350.5774.10025846426628062837.b4-review@b4>
In-Reply-To: <179734110350.5774.10025846426628062837.b4-review@b4>
From: Kangjie Huang <flamboyant.h.01@gmail.com>
Date: Sun, 20 Dec 2026 08:55:55 +0800
X-Gm-Features: Aa3M54rQy04qY1TqNjYocDc4a2ljkZap-JJlb0qLibAfFKrObK0-xThnGHR4JPQ
Message-ID: <CAAW0U4YbCKNs-PYtBjy8xfU3JRWyAaWhsefS=QMc-FNRd-p8jg@mail.gmail.com>
Subject: Re: [PATCH v3 0/3] hw/riscv/k230: add IOMUX register block model
To: Junze Cao <caojunze424@gmail.com>
Cc: qemu-devel@nongnu.org, qemu-riscv@nongnu.org, 
 Chao Liu <chao.liu@processmission.com>,
 Alistair Francis <Alistair.Francis@wdc.com>, 
 Paolo Bonzini <pbonzini@redhat.com>,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>, 
 Palmer Dabbelt <palmer@dabbelt.com>, Weiwei Li <liwei1518@gmail.com>, 
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 Liu Zhiwei <zhiwei_liu@linux.alibaba.com>, 
 Fabiano Rosas <farosas@suse.de>, Laurent Vivier <lvivier@redhat.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2607:f8b0:4864:20::b134;
 envelope-from=flamboyant.h.01@gmail.com; helo=mail-yx1-xb134.google.com
X-Spam_score_int: -17
X-Spam_score: -1.8
X-Spam_bar: -
X-Spam_report: (-1.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 FREEMAIL_ENVFROM_END_DIGIT=0.25, FREEMAIL_FROM=0.001,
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
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Junze Cao <caojunze424@gmail.com> =E4=BA=8E2026=E5=B9=B412=E6=9C=8815=E6=97=
=A5=E5=91=A8=E4=BA=8C 21:25=E5=86=99=E9=81=93=EF=BC=9A
>
>
> Hi Kangjie,
>
> Gentle ping on this series -- it looks like there hasn't been a v4 since
> the v3 review back in August. Are you still planning to follow up on
> this series?
>
> If you are busy or no longer have time for it, would you mind if I pick
> it up, rebase it onto current master, address the remaining review
> comments, and send a v4 (keeping your authorship and Signed-off-by)?
>
> Thanks,
> Junze
>
> --
> Junze Cao <caojunze424@gmail.com>
Hi Junze,
Thanks, I will follow up on this.

Best regards,
Kangjie

