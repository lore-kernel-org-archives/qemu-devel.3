Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26ABB606A32F
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 09:30:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s90Dm+Zz
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYKBM-0006BY-1u; Tue, 01 Dec 2026 04:29:52 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <w1355457260@gmail.com>)
 id 1xYKBK-0006B2-Mt
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 04:29:50 -0500
Received: from mail-pj2-x04.google.com ([2607:f8b0:4864:39::4])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <w1355457260@gmail.com>)
 id 1xYKBJ-0000Ak-40
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 04:29:50 -0500
Received: by mail-pj2-x04.google.com with SMTP id
 d9443c01a7336-2f14dd53363so6843855ad.1
 for <qemu-devel@nongnu.org>; Tue, 01 Dec 2026 01:29:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796117387; x=1796722187; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=YGQ21iFO01CpIV+LyPen2+OTIxiPhZghq1Rut8xmwXc=;
 b=s90Dm+Zzh4ftOTuiNGDCNMTDm4/0fOA6SArkGvmDOzLsDPyRSRiKCozNrbKvC8c7qk
 2/tjWK0VsYWwE3qotqVaezC50GKIi0RMvVC0rHvWu6BWRD5SXXNRmdxsbT9fjhNye4As
 OB4/sGKc8GqSj7yv6HGyvk002sZN2aPGXDEK4NoFJrcaKdan03NYYyksCYOqSrKXga7B
 ROtqvBZX9I7UKtN+FMMN8s09ujkD/Pw2wNbuEtACJ1B8zdORXpFjkuxtQwt9Ts41Aq5s
 ilkMN/R2+IXCWEHac3BqwgW//lolQuYZA13zegYF0aEsEydUU2Fr2VVFGYqZQFauZtWA
 I4Og==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796117387; x=1796722187;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=YGQ21iFO01CpIV+LyPen2+OTIxiPhZghq1Rut8xmwXc=;
 b=ebmKfsJtcVSHvfuUG8Ze23Hsr3hpZGCSeAAtFexH0N/Lw0+Ye6gfprBI6Mh+S0CO+w
 sGdMeGE3tZPjza2oj4NJmSG6DChYfnsSEGJEgTASF8+zGrSOCASZeY+Lab6sGPmVa7zn
 TRtb65y7VMg/yg4If8GATnbinRxeDxxj3bMDqAxG1oRu3u7820R/Lxug2wTwaOi0WvWv
 mFrYBq9l6SOSlTqX/RZVF+B9Pq5jsG/sEA1OLuvSk1yquauJZbKKxfjiqFZrCujvIive
 ODj7JBC4lRmmNhLSbaKIW8DI+7Vddv29Wr1Ylw1bzMMauMSsFJePiqUeqK0W/vWDaBf4
 +Imw==
X-Gm-Message-State: APuU4Z9G2mO2pqm4F5QlHmsTm11EOHA61q2daH6MEWc3Ge9OZmu8Z4ev
 O1Eto9T1AJnPqwYZYb66rFHFLcey9brhHEDjuyfA1g2J17NT12hNKE/C
X-Gm-Gg: AZFdTZePuPSI1MLKDQO+/Op49RYdvxIMxUd+BuUBUlQ+ioUe9fHngidOwilLjPS63u9
 ZVl3lqUO8sls4d6/eht3drxIBbBCam8aq5p+i8ExeQF22Lv+r/5TCFtE37+vV5sfe8WB4fkGM5T
 sp3YeQ/hqIjEgkr/q7TMKrr0gJZ7NnVOp2ZzBnevcHLwG1k7lL+UNa/8g6brcHDV3cTziwDw0R/
 LROVRLr2P6zTI8hr/c+f+WUixsGPJMbZqXKettUE8S1KVv+bDQZ+m27hk9IhnU7A1x2V6lmE3ex
 RMndK4S/bDUwspCXfL3+xjzhRI4oBPDSmxxKrnO2Cy5A9T9vajNyt/X+nyD69mqMk7vyUc5vzAR
 Y74zU9xUZka7L9yoacQCUApyZMliED+AWfuOf+2X0ZMwPe0PzUTBS5Ccq5i+i5UB0oyakV2NWI8
 QyHikFj160s7dx361Yo2M38H5i8dpC4n++AKnmOfgZr6W6AF5td2mxDjrgNQ83lBW9PPo+5CDZ/
 zJ2yuuFqo3IPzBQ44s+LisLlH2k1Sn4nUfNF1B9dYAI/I1tvThcMTFwZM4O+ZeNhR3xz8szGIyL
 MzRfo7KXQ0HvEMf/Ef8zUOaJcw==
X-Received: by 2002:a17:90a:e7d0:b0:3ab:e588:c275 with SMTP id
 98e67ed59e1d1-3b41c8d4881mr33315166a91.20.1796117387035; 
 Tue, 01 Dec 2026 01:29:47 -0800 (PST)
Received: from nixos ([2409:8a28:ae4:7f20:f19c:719b:b7de:b33a])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b4b3c71192sm41348996a91.5.2026.12.01.01.29.44
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 01:29:46 -0800 (PST)
From: Zixin Wang <w1355457260@gmail.com>
To: Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>
Cc: qemu-devel@nongnu.org,
	qemu-riscv@nongnu.org
Subject: Re: [PATCH v2 0/9] Add Spacemit K3 Machine
Date: Tue,  1 Dec 2026 09:29:31 +0000
Message-ID: <20261201092931.806171-1-w1355457260@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261129-spacemit_k3-v2-0-462c078463e9@oss.tenstorrent.com>
References: <20261129-spacemit_k3-v2-0-462c078463e9@oss.tenstorrent.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:39::4;
 envelope-from=w1355457260@gmail.com; helo=mail-pj2-x04.google.com
X-Spam_score_int: -17
X-Spam_score: -1.8
X-Spam_bar: -
X-Spam_report: (-1.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 FREEMAIL_ENVFROM_END_DIGIT=0.25, FREEMAIL_FROM=0.001,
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
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Anirudh,

I tested v2 (base 8f66cb7904) on x86_64 with TCG.

All four functional tests pass:

  ok 1 test_spacemit_k3.SpacemitK3Machine.test_spacemit_k3_nor_linux
  ok 2 test_spacemit_k3.SpacemitK3Machine.test_spacemit_k3_nor_ufs
  ok 3 test_spacemit_k3.SpacemitK3Machine.test_spacemit_k3_sd_linux
  ok 4 test_spacemit_k3.SpacemitK3Machine.test_spacemit_k3_sd_ufs

The Linux boots reach "smp: Brought up 1 node, 8 CPUs" and the shell
through SPL -> OpenSBI -> U-Boot, and both UFS cases list hello.txt with
"scsi scan" and "ext4ls scsi 0:1 /".

I also adapted the qtest from my model to your machine; all five tests
pass:

  ok 1 /riscv64/spacemit-k3/topology
  ok 2 /riscv64/spacemit-k3/address-map
  ok 3 /riscv64/spacemit-k3/timer-sstc
  ok 4 /riscv64/spacemit-k3/imsic-routing
  ok 5 /riscv64/spacemit-k3/uart-aplic-imsic

They cover the 8-hart topology and QOM paths, the SRAM/DRAM/APLIC/
IMSIC/UART address map, the ACLINT timebase and stimecmp, IMSIC routing
between harts, and the UART0 -> APLIC -> IMSIC path. mip.SEIP and the
MENVCFG.STCE interrupt checks are not testable under -accel qtest because
it does not run the TCG timer setup or the riscv_cpu_set_irq() mip
update.

As a regression check I also ran the other riscv64 qtests (riscv-csr,
iommu-riscv, milkv-duo, k230-ddr/wdt/gsdma/decomp-gzip); all 33 tests
pass.

One crash found by the address-map test: reads of the M-IMSIC window
dereference a NULL MemoryRegionOps.read. I sent the details as a reply
to 7/9.

For the series:
Tested-by: Zixin Wang <w1355457260@gmail.com>

Thanks,
Zixin

