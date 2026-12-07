Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6194C606A31F
	for <qemu-devel@archiver.kernel.org>; Mon,  7 Dec 2026 00:58:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a1ppTdkh
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xaN3J-0005pw-J4; Sun, 06 Dec 2026 19:58:03 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <gustavogyn@gmail.com>)
 id 1xaN2t-0005jw-V8
 for qemu-devel@nongnu.org; Sun, 06 Dec 2026 19:57:40 -0500
Received: from mail-dy1-x1330.google.com ([2607:f8b0:4864:20::1330])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <gustavogyn@gmail.com>)
 id 1xaN2s-0004lS-Gv
 for qemu-devel@nongnu.org; Sun, 06 Dec 2026 19:57:35 -0500
Received: by mail-dy1-x1330.google.com with SMTP id
 5a478bee46e88-3874cf7625cso3487247eec.0
 for <qemu-devel@nongnu.org>; Sun, 06 Dec 2026 16:57:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796605053; x=1797209853; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=tdPhHeBXj6xSDFEDqseyhABGFGF1z0BQBfWJsTE3rQc=;
 b=a1ppTdkhmjmDWiqpLpCwudT75Q3WcNgYDU/Qo83zeExLx9Ir+NERr5WfOxg1zztCOv
 esN3Z1FGdhkCsv3ZZQhRPPllIUlMoKT+pcAtWgCRpWuUEM5YPwMlnOTTDCber6oHZAeG
 HXXwhZA5B1jhff+wCmq2hUhgt0eaTMG3F5vAZalogqyQKyyva9v0JbtVHA+oJja3tjaU
 3yylwV1ZtW435dZ2cG/qkOoUK0QNocJ0ikx/0nyXhkl8O4VjCVjig3cjojiewehJRTgs
 zNehnVCG+fxtmwkKeOajwXeCMUK7m8OSwAASs4ibOVjgPv2+9Lssex66975ivLZjXPTG
 BsCA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796605053; x=1797209853;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=tdPhHeBXj6xSDFEDqseyhABGFGF1z0BQBfWJsTE3rQc=;
 b=muoLHNUYX0u5JFqwfAqsj6g7ljrEY/34ewzlLqj2fx4nSpjjUAZzqhXHXmhwL0K9Z4
 WLHVyzyQpCFhTEdIypj0I0/3yhtb9PFwlpr3/12yeXo71ykUJebgAJmyYHGwNJ9AAxGv
 2JpISNb0WsGkc67jUqi+8cMZRlNSXodE7n336of4HtII5hpSDiYGB9QrjpYLt8Fvrnzv
 SkYzRQGtDrvfdI9jkqrMGDrsBxdYFnH9NTdY9b+YNgbdQbXV3u5zLIcFKT6vLbybafaj
 pQpQ6qoSTIVpC9vm+gwrdYtSWETW0Seo3k65CNpP5AS8B9wKGSxJzY6AAnHpkTdLJduh
 1JEQ==
X-Gm-Message-State: AB4q+uHz5D6piN0wTV+UEKkfSsaY2084jZU9UgEeBERvfZQOkbPJOsp6
 8r9pWYqgUMPu2b7ojfHNqjZjgcoJ3Bx8wb/VP+ZTo/ev1X/LgFfEGEjiYV+5kg==
X-Gm-Gg: AZFdTZfO7ezGdOpkte4gGERcvXYe8naQj60UyOLEn62W+swMtbcurFTdQuLzgCs6hH/
 VBFtnCpQvXsC0vsnDr8JT6c8l/yWaScAySh+BUkGN7hHov0/x4E7dO/+MUsRfRJtcwDepwLFp4o
 HScCma+jE6D4LSaBhXwENrOcoGAYIWstwWdp6vhbrIUq+X3/dX1N+65bick6d7mKuDWQNayxReN
 eHiiDjD1mVrtXf4jknl4NXK+r8i56xPA3dsfct9f97AqSOQ97s3uZIli7Z5rUP3AzEMco2MPqsU
 0n4jJMN0X49AorcQQ3Uk+N3+5owF9isATGnh61UnU1DZnAEjVbsZV1/uDjt4zxwgd94wMsRPA3N
 aBT4dC1epGkc6jN66fhDQqC3x0rTiqLRgoSlerS+nvzwZArQXTBCiW4mmSHxUjN7Yj6WJ3C6cu1
 SUrIPo7OXcSIsM6tD2eEtlMLLsFaUd+x0v7Uapg481jNOLev9wx5ohVHK/32zZa8Jdk0aXt50bI
 Xcc93/I8IKMtDX06yHLAM82QW3CHlf+PlGx9ynaiLtuKz/nhW4mhvxzfQxk1n3onVxKeUF+DGOM
 UyI10xaZl0kPVon/Xno5L/NuqurXEEdsO6vnc/dd9e7Pzm59eVFxILWCA40=
X-Received: by 2002:a05:7301:f23:b0:386:d310:4c1c with SMTP id
 5a478bee46e88-3875216e25dmr9624227eec.21.1796605052869; 
 Sun, 06 Dec 2026 16:57:32 -0800 (PST)
Received: from [127.0.1.1] ([200.9.19.104]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-3875224312fsm36410634eec.26.2026.12.06.16.57.31
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 06 Dec 2026 16:57:32 -0800 (PST)
From: "Gustavo A." <gustavogyn@gmail.com>
To: qemu-devel@nongnu.org
Cc: Alex Williamson <alex@shazbot.org>,
 =?utf-8?q?C=C3=A9dric_Le_Goater?= <clg@redhat.com>
Subject: [RFC PATCH v4 0/3] vfio/pci: Wait for NVIDIA GB202 FSP readiness
 after reset
Date: Sun, 06 Dec 2026 21:57:23 -0300
Message-ID: <179660504317.2273589.15106838060069064594@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::1330;
 envelope-from=gustavogyn@gmail.com; helo=mail-dy1-x1330.google.com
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
X-Spam-Status: No, score=-8.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Fixes RTX 5090 / GB202 grey or blank screen on passthrough boot by waiting in
vfio_pci_reset_exit() for the BAR firewall and FSP readiness. I've included
patch 1 so this RFC applies standalone on master, and you are good to drop it
and rebase patch 2+3 onto Oscar's Resettable series if preferred.

I've split the changes into 3 patches (Resettable conversion, raw config-space
accessors and GB202 wait). While doing this, I've re-written and simplified it
manually following LLM usage guideline. As requested, I've also made the
following:
- dropped -EINTR, is_rtx_5090, Radeon guard and PCI_COMMAND retry loop
- switched to qemu_clock_get_ms(QEMU_CLOCK_REALTIME) and split preconditions
  into early returns
- added x-no-nvidia-fsp-wait instead of reusing x-no-geforce-quirks

Testing was done on an RTX 5090 passthrough to guest on Linux 7.3.7-2-cachyos.
Both cold boot and warm reboot showed normal display output.
Passed checkpatch.pl and builds cleanly per commit on master.

Thanks,
Gustavo

Gustavo A. (3):
  vfio/pci: Convert to Resettable interface
  vfio/pci: Export raw config-space accessors
  vfio/pci: Wait for NVIDIA GB202 FSP readiness after reset

 hw/vfio/pci-quirks.c | 118 +++++++++++++++++++++++++++++++++++++++++++
 hw/vfio/pci.c        |  32 +++++++++---
 hw/vfio/pci.h        |   6 +++
 hw/vfio/trace-events |   1 +
 4 files changed, 150 insertions(+), 7 deletions(-)

-- 
2.56.1


