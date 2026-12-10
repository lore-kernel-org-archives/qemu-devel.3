Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A433A606A327
	for <qemu-devel@archiver.kernel.org>; Thu, 10 Dec 2026 16:45:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YE21K/xE
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbhGY-0007Re-U0; Thu, 10 Dec 2026 11:45:10 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <flamboyant.h.01@gmail.com>)
 id 1xbhGS-0007Og-9S
 for qemu-devel@nongnu.org; Thu, 10 Dec 2026 11:45:07 -0500
Received: from mail-yx1-xb136.google.com ([2607:f8b0:4864:20::b136])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <flamboyant.h.01@gmail.com>)
 id 1xbhGQ-00028y-Ls
 for qemu-devel@nongnu.org; Thu, 10 Dec 2026 11:45:03 -0500
Received: by mail-yx1-xb136.google.com with SMTP id
 956f58d0204a3-67db0791748so2314609d50.1
 for <qemu-devel@nongnu.org>; Thu, 10 Dec 2026 08:44:58 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796921097; cv=none;
 d=google.com; s=arc-20260327;
 b=sIa73c0Tt1QctSYj1+XaQNGsCDXR9yo3BijXIggI2THiB79xcyT4NJU9Ovn/fvKOek
 0OeAuv2QVecqIqDCOg0Op3mqHBCy99xwI6MwJQjQemqgCVJv119faTkae1xTVio6yC0w
 vFjrVhiEAvMORcvgl8qVjv7EfTG2yHISMh73cDz1SXQnrospmMOGmU6QnbIa9hNDzqa0
 vAFwMld+ymXGZaLXo2cuZ5P94XENJEZFtuCWiLUQrqJ1RzC8rj67agKT6KvGsphNGn3n
 VvLTGTe4yjliSubMi5ES8lNoiZjmLGfof4cqZBxkc3nbpaahFwWX9jYM9rsjjYduCzKV
 rNCg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=1mRgDSJqhk0/P4SbMpFRUmH3WcZaP7LaC0xwG2CDGk0=;
 fh=zG5nmwS3tOeEiZS/4fJgU2BVsc3RiUD2EpGpshwUde4=;
 b=dV8HQS/jx/q6X9aoLijb1AuUnPERfDv7mHukvGeFoDzXJObXcKlqCbaqevJXAPVD3e
 ta31TAQzCJE1czP4cd2ZlJQ0SqY2RNLh2yTm+rBCZNRbrCrU2QJgXCU0W5j0knH8gCbb
 gy+Jv5/6ZIr1qr/E4J8VBCkPb8qu5hrKu2EiqHEhLtYiAHOv7r+XFVVINaWxw889qnMS
 oJ6bGmSyLkhUzI9QckNPvMmvA/UF0hIPgbP7zcMKYOhDSFpUM0KU8j4v95DdSfR9PMaC
 jUFjMSrhHNh7fheKnF0dhP+oG/u2JoeaGjT7WBCg2oozgkNkwUFJXGswfCtIoe8Fna1e
 p9Cw==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796921097; x=1797525897; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=1mRgDSJqhk0/P4SbMpFRUmH3WcZaP7LaC0xwG2CDGk0=;
 b=YE21K/xEkIJ72jdEGtfQmS2h67X2yqE5kPZswj0zVIU91ZKRk/hrunRpe4ytOC9PRU
 cXT3hgvEGif0VgZyala7VmxqGvE/MrN3SV0+c30rS8t3W42Y+PQ1T2XvZIqLTnYgw/sV
 /ZtAIogj85vHCWPPzLdydjvwue2uDW1T++sNtVS1gXzwCxoGUwGGrP6lDJF2D2bIovFQ
 JzVjrvJO75gweDDBkaIQO8vIRKAsvmqiRKEQt4WL6xNpHro8zjZ6Trs3JN+cAmGjjyO/
 4f1o6k5NmJnCwuuJbJznZwQ5MyFP/ZnSajh2r+TcKFsR4FH5ODepGY1yA3oLTrkFAMAs
 ADJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796921097; x=1797525897;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=1mRgDSJqhk0/P4SbMpFRUmH3WcZaP7LaC0xwG2CDGk0=;
 b=RZzdazYj4Q0en3cxqkiCEgT7BLge5+did7wSQLDMIrvXnCbutbfiGOcarzzY2Afa5a
 /r/ckk+/muVJCTju0PGZdyRLJjqfd+07Gon6u7uNTN6ILBTuAwDEhw7x0m5WcVXa3Hrd
 bxzW6dwPl4K3u0BRY6He0KV5mnA2fe1VZiSp0JhZcFufNgYjWs3YNFHCZ4G0PQ1qD3xk
 DYsYoyZxQi+r6Ttjjevzop5hvlpggU60z7x+SNAgcPWsmBkxjFeocaVUBSpZBSQBh9P+
 +RenqXpkLHdolMRPaifmplnw6JXUKuTLUBqOFAkAsC/WKoKBdqlOXad+uGzQ7Jtr025E
 HwKA==
X-Gm-Message-State: APuU4Z+2T2pt2p2uK+T8EdEh9arTATAZV/L9ofBh8ApuL0ACcFbKy6rh
 lxEjU7pdUdP4aHieUE2Gg0vkNhE+CFl1CKsQsv6q6QDMzDmk8P4lPeR4HWPXm6702v5kjNjRQJ9
 oHYPgZx0Gl2ptqWwx9ZgZ1sNAy1kqUXU=
X-Gm-Gg: AZFdTZcaJkUJ2O0uta4wCnJyG1sfQ2H53Kur419qMxoOwDyIE+yPFtYdcCQqBtBs03B
 NXJWFKGEfmDedM4EnW8RqbJ1AOy59nKG9CW7MWuLX+LbhFPqOV6fvp5EcctAYOInK2rgGzict5j
 b0aNHgfI32Wy3ev3Hhvi2WC1qWXbBfzOwNL5eLDryqOd5X+3OZ8JQlp5xBZhsxI81BqpPQ4nLqV
 50ovv3LJaIuwRhm06tBjr0Qvvt6Bww2ZngI6QPTL7FfKtgSPLdOUSJkQILX8RI1B9kRjNv68XF5
 3JCCqD7b+selr/X/415h0jE3lUdT3DL4OHbmtTRB3NM6EUEUdliizxaPvrGJ/OQuC9bFsmaYlO2
 R8lOyu2Dakxw8jQ2Wa3AYjy0fBZmyvnNMYvo=
X-Received: by 2002:a05:690e:810:10b0:67d:9d2b:91ab with SMTP id
 956f58d0204a3-6802db420f1mr2128619d50.71.1796921097217; Thu, 10 Dec 2026
 08:44:57 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20260831-t_v4_spi_patch-v4-0-370d416f26b5@gmail.com>
 <20260831-t_v4_spi_patch-v4-1-370d416f26b5@gmail.com>
 <20261210071344.GA24346@pc67698-2615.sto.se.axis.com>
In-Reply-To: <20261210071344.GA24346@pc67698-2615.sto.se.axis.com>
From: Kangjie Huang <flamboyant.h.01@gmail.com>
Date: Fri, 11 Dec 2026 00:44:46 +0800
X-Gm-Features: Aa3M54pN79TidKYZLouUK8FP-ayI0arvfn9b1gvcO-NRjW_m7dDGxn4UIcWzweo
Message-ID: <CAAW0U4a8jpCWpiYT4ML2Ojsu-pnVxgURr7kyAfwz6ASAJnW2sg@mail.gmail.com>
Subject: Re: [PATCH v4 1/3] hw/ssi: Add Synopsys DWC SSI standard PIO
 controller
To: Henrik Grimler <henrik.grimler@axis.com>
Cc: qemu-devel@nongnu.org, qemu-riscv@nongnu.org, 
 Portia Stephens <portias@oss.tenstorrent.com>, Bin Meng <bmeng.cn@gmail.com>, 
 Chao Liu <chao.liu@processmission.com>,
 Alistair Francis <alistair.francis@wdc.com>, 
 Alistair Francis <alistair@alistair23.me>, Palmer Dabbelt <palmer@dabbelt.com>,
 Weiwei Li <liwei1518@gmail.com>, 
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 Liu Zhiwei <zhiwei_liu@linux.alibaba.com>, 
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 Paolo Bonzini <pbonzini@redhat.com>, 
 Fabiano Rosas <farosas@suse.de>, Laurent Vivier <lvivier@redhat.com>, 
 Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2607:f8b0:4864:20::b136;
 envelope-from=flamboyant.h.01@gmail.com; helo=mail-yx1-xb136.google.com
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
X-Spam-Status: No, score=-8.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi

Henrik Grimler <henrik.grimler@axis.com> =E4=BA=8E2026=E5=B9=B412=E6=9C=881=
0=E6=97=A5=E5=91=A8=E5=9B=9B 15:13=E5=86=99=E9=81=93=EF=BC=9A
>
> Hi,
>
> On Mon, Aug 31, 2026 at 07:11:12PM +0800, Kangjie Huang wrote:
>
> Tested-by: Henrik Grimler <henrik.grimler@axis.com>
>
> I tested the model through the spi-loopback-test driver in Linux. All
> its tests succeed without issues. I also experimented with adding
> support for the APB SSI variant, and there is pretty minimal register
> translation needed to support both variants, hopefully I can send a
> patch for that after this lands.
>
> Thanks for working on this!
>
> Best regards,
> Henrik Grimler
>

Hi Henrik,

Thanks a lot for your testing, and for your work on the APB SSI
variant as well.

Hi Chao, Bin
if you have some time, could you take a look at this
v4 series, especially patches 2 and 3? Any comments would be much
appreciated. Thanks a lot for your time!

Best regards,
Kangjie

