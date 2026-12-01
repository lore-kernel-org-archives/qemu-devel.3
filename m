Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62B3E606A31A
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 15:07:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tenstorrent.com header.i=@tenstorrent.com header.a=rsa-sha256 header.s=google header.b=dP4dwtxG
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYPRZ-0003aY-VE; Tue, 01 Dec 2026 10:06:57 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <asrinivasan@tenstorrent.com>)
 id 1xYPRX-0003Zo-PG
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 10:06:55 -0500
Received: from mail-yx1-xb12c.google.com ([2607:f8b0:4864:20::b12c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <asrinivasan@tenstorrent.com>)
 id 1xYPRU-0000PW-Ly
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 10:06:55 -0500
Received: by mail-yx1-xb12c.google.com with SMTP id
 956f58d0204a3-67db8985419so1775830d50.1
 for <qemu-devel@nongnu.org>; Tue, 01 Dec 2026 07:06:51 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796137611; cv=none;
 d=google.com; s=arc-20260327;
 b=KGwtUG4Rz3tqhpDpyh/wjzqkAhRREgFnAafylgm4nb2PUwVX/3/0JpcNUwpqTBQex3
 1uM5wrezYOAX41qIez4ifl707fBDz2xYfFtC+Ii9fEISosPBdWOyYzMdzuxA+tB5zKCx
 OuABDDts6zVXdBurUmf3sDwAoPFifR/fexq7Ha3a6NXMc7lBZu1UY1VrQo2NDkngg9t7
 s1jQa/hkxac+8WE7fNDq9ulHTtMYPWxdT8gsTjh9ntcyIYNMWKqoWDiRHdvAlGw9LZlG
 VQ2pGfXAFb/O+hVbARGJ/uFYJPGCy5M7DoCKHvBoBZ/eqVkdZF2w/JLfMFFqZJ/piiB9
 i0JA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=PHaFqV2OkVc4a46D/1irTU80tkQNKJrUddsG2SE9Zxc=;
 fh=IgAhWam1Q4/kWvyxMR7OYLV9jEvzr3Pi4yVMRVllcV0=;
 b=fJxyF6XjOctYfNSv1/II2H5za1weAK8GBo2x9130YxIn+7jie3job2FuK/qkQXSvMm
 jtMZb1luZ8Q37tCwvTaWhyduje14JqyQ/8f0OFczpt4K+oLZj8WRCN69C7Uk2Q7wOKwa
 rJsdb1m9i1csg2HJe/gXvZKhu8z3DP/y6R3tA5S+ZVuai+SK2z4wERlN/giPBwo9xnTd
 dsdQw0usaB4FiTBbEOZ+QpX2PSdshx0BicTW5cQ8qrn+r1dmazcBKsbpvFMQvMBzMjeV
 NNC4usmWmdTE9KwQIX9FjUoPaBnU5DEDHNZiiSZLqhP0e9Z4nouUsa5cJJcV9Fd5oKUj
 TPjQ==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=tenstorrent.com; s=google; t=1796137611; x=1796742411; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=PHaFqV2OkVc4a46D/1irTU80tkQNKJrUddsG2SE9Zxc=;
 b=dP4dwtxGLLmAZYiQ/hxueMqXQWx/cXoLHkCG3cI6g8jKAXSvjfJYP7l3qE/vyxOJqD
 NG/ETQuh+kDBM97nKQSlsgYwxZJHWp2AWwmESmoFXJfTAQ/UpJo1lb7B1cUScOnkmqUm
 i2fdv4GGWpDDNWyR43xaiFMa1zqIfYf5hcCt+MnJftsk23EWeT+1q2hJmiBLSB5jbVHQ
 lhXhMzshrCEwstFrW7VEE5sVaATDul66pZfLpQuJkkDcnsn6uIvaGr30WJcnfmKIkAHr
 XUoGAjeOH812py4NHwijnUn8dprq7fIoQb6/OXPIng7GV1CrhDDbwnjRPoUSxEmi2RVD
 C1ZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796137611; x=1796742411;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=PHaFqV2OkVc4a46D/1irTU80tkQNKJrUddsG2SE9Zxc=;
 b=bvcdT6+u7mCNSQCQx3AfXEP6PwyM3T6IlHA3ODh0tWB/8hxxjmJVZFYE9eE3qqipYy
 tDcSK0GXvXcs/W1eLJ0wp08vbFKpyRBxWzZUK16LThf6aHPE+ySTu8PTIkS4N+X82/GJ
 8iGYR6V3GcpwEip4emgB1p+wmSItcVRp/lsZGx8NC8e32AEbEo7yH1pBRofKpOoPMLsA
 qepc2c3vdcXCUNI3T31zQ9+sAv7RBboa6IFjNyfOKwVb5sDxC86EWd7Z9ka5ty37z0Xf
 Qf5j2+lto8w4MF0OIwQngVL2Y1mz0kc/ONoHzo9pSHjO12Lr2bx8kZKHuY6sIc88Ttx6
 /B0Q==
X-Gm-Message-State: APuU4Z9DiUZEIPeXyuStoKopytZrt3V5GjdFXBH4GbFCeJLnX2q8gE4p
 3cRzjJdoDCHL8hfMzJs/6q/5jPx8oQraYP2lu+A/HF9wEKzO7v8D2gz50sGYJhBnn087xNsEwsc
 UhbaU1VifxH+jrHy1sZLsfMppqBxuxjDZLIeEOBGUct0xkK0wRHklq0s=
X-Gm-Gg: AZFdTZdjdVba+E23tiHJbXPha6RWihbpViEYuDtqvVg4jL8fjXtVJ39UKJxdk2pa5DU
 YWx7EkUcnMHSvNClRs4HY+9UFWUCVtUtzdl5vwiOZ9Wk+UzY5pNrk1eRynPKSYyXiU5J+b/DGD6
 k2lynqtTZgw/e7ETx8WG+dWwKcfi2/tqKPCEGJ8EXEzBT13Ata/tN2pUh7JmwI0kJqOOvxmjBGH
 qcPTWUuIca3wWzYcowKl+ZSPCeq4vaNeX+7aK+lj6imCiDv9hBiHO8SyeAVvs+MtkEPqKsP3cih
 q7VX/X3Z0oHbdaFWCsaMGB3y8KAnlJ1PsDCZWg0jQvGC7AOqtMdZfdUACVNA8l7Fptn9K6wJ0QU
 FOgJYfg0YCnUf3Tv9WRufIQbaitedLAIFwsZzCbl73X3tvDQ33DEAYnfrz3/GvBbkHaM=
X-Received: by 2002:a05:690e:1287:b0:67d:b5fe:1ce1 with SMTP id
 956f58d0204a3-67df44101bfmr16569330d50.20.1796137610678; Tue, 01 Dec 2026
 07:06:50 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261129-spacemit_k3-v2-0-462c078463e9@oss.tenstorrent.com>
 <20261201092931.806171-1-w1355457260@gmail.com>
In-Reply-To: <20261201092931.806171-1-w1355457260@gmail.com>
From: Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>
Date: Tue, 1 Dec 2026 09:06:39 -0600
X-Gm-Features: Aa3M54oW4n93va7z0LUymdj7kxZnSO5ZFm0vIAxCM_N_N559sXhheThxOYcFcuk
Message-ID: <CAEev2e8PPFtCdxOw+9pVtkjdzDd7s_a70ksfmOS9ha1=u480iQ@mail.gmail.com>
Subject: Re: [PATCH v2 0/9] Add Spacemit K3 Machine
To: Zixin Wang <w1355457260@gmail.com>
Cc: qemu-devel@nongnu.org, qemu-riscv@nongnu.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2607:f8b0:4864:20::b12c;
 envelope-from=asrinivasan@tenstorrent.com; helo=mail-yx1-xb12c.google.com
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
X-Spam-Status: No, score=-3.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello Zixin,

On Tue, Dec 1, 2026 at 3:29=E2=80=AFAM Zixin Wang <w1355457260@gmail.com> w=
rote:
>
> Hi Anirudh,
>
> I tested v2 (base 8f66cb7904) on x86_64 with TCG.
>
> All four functional tests pass:
>
>   ok 1 test_spacemit_k3.SpacemitK3Machine.test_spacemit_k3_nor_linux
>   ok 2 test_spacemit_k3.SpacemitK3Machine.test_spacemit_k3_nor_ufs
>   ok 3 test_spacemit_k3.SpacemitK3Machine.test_spacemit_k3_sd_linux
>   ok 4 test_spacemit_k3.SpacemitK3Machine.test_spacemit_k3_sd_ufs
>
> The Linux boots reach "smp: Brought up 1 node, 8 CPUs" and the shell
> through SPL -> OpenSBI -> U-Boot, and both UFS cases list hello.txt with
> "scsi scan" and "ext4ls scsi 0:1 /".
>
> I also adapted the qtest from my model to your machine; all five tests
> pass:
>
>   ok 1 /riscv64/spacemit-k3/topology
>   ok 2 /riscv64/spacemit-k3/address-map
>   ok 3 /riscv64/spacemit-k3/timer-sstc
>   ok 4 /riscv64/spacemit-k3/imsic-routing
>   ok 5 /riscv64/spacemit-k3/uart-aplic-imsic
>
> They cover the 8-hart topology and QOM paths, the SRAM/DRAM/APLIC/
> IMSIC/UART address map, the ACLINT timebase and stimecmp, IMSIC routing
> between harts, and the UART0 -> APLIC -> IMSIC path. mip.SEIP and the
> MENVCFG.STCE interrupt checks are not testable under -accel qtest because
> it does not run the TCG timer setup or the riscv_cpu_set_irq() mip
> update.

Thank you for testing these. Please send another patch series to add
these qtests in once this machine gets reviewed and merged in.

>
> As a regression check I also ran the other riscv64 qtests (riscv-csr,
> iommu-riscv, milkv-duo, k230-ddr/wdt/gsdma/decomp-gzip); all 33 tests
> pass.
>
> One crash found by the address-map test: reads of the M-IMSIC window
> dereference a NULL MemoryRegionOps.read. I sent the details as a reply
> to 7/9.

I didn't implement reads for this window because I assumed that no
software would have a reason to perform reads on the IMSIC memory
regions. But since the IMSIC implements reads (like you pointed out),
I will add this in.

I will add the fix for sysbus_realize in the UFS controller that was
pointed out too.

Regards
Anirudh Srinivasan

