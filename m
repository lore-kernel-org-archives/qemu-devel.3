Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C51A606A31A
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 15:44:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=irhRQSHZ
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYQ1V-0006ep-4m; Tue, 01 Dec 2026 10:44:05 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYQ0n-0006Ve-BL
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 10:43:23 -0500
Received: from mail-pf1-x431.google.com ([2607:f8b0:4864:20::431])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYQ0k-0004sh-27
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 10:43:20 -0500
Received: by mail-pf1-x431.google.com with SMTP id
 d2e1a72fcca58-8b271e573adso5149551b3a.2
 for <qemu-devel@nongnu.org>; Tue, 01 Dec 2026 07:43:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796139796; x=1796744596; darn=nongnu.org;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=WstL1nPd8IoPzVQNsWWS1FC+zZPyNEi5e7RWlFFaLCY=;
 b=irhRQSHZ4NN8cfgtxPtyCffZDigfXxLK0bTG3MwPkeweMhY6pJMQaxzb3e6iybkF0h
 HPZgcsfJ5fgDacnzomD9+kEpJwd7Kd8AaMGteLN+5dhUVr5pxC8TrFRavlQ9JpJI8q7Q
 1j8kiDVEp2LK271xuDhFGD6bLFkRI4LLYG4aEz94wZgW0HuOoRmMNXMBQVQySkj1upeV
 e4z4XPD2Fyu3NnbTT+3sZBI4xO0G2IMAgVfKKN1Y9HJArs52rFXdgZ4Ccqg2iim7Q6zZ
 q5ea8lQW5S/tTT169vdm+TQXBJWx0tz8maQpk4of+mLTxzSzpvwUCxoBtPXIr8gtSc0q
 JEvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796139796; x=1796744596;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=WstL1nPd8IoPzVQNsWWS1FC+zZPyNEi5e7RWlFFaLCY=;
 b=czW6H0LApyP5TC3d/NK/uwtDsPun6Nm+XRjPfrIqijhhlR655DfVNQcHkpRO/OErVB
 UId7pY4fbQ+bKwj9/x2jFT2ldeBxgArFa/kZjhVuOOX7ptffwUqNsfpeFAUQbcoDDlTx
 w16qWns7oIuyameWxFZSJ4OfytstVirG40p9Y2tNGBUXEB1Wyp+7nuZi78HOelB02NWR
 BZc0sHiRvRmSqSjYSziXc6rSk9JyKkslfjOj7poe3P0i0cyW7G0crCeoFv6iIbSTDelL
 pvH3PmEcoiGEhJqGbZvgwS+bCFTToICqcfKWzLkZqEAxcvcff/Wwu05kY2PER+f1KRa0
 D1rQ==
X-Gm-Message-State: APuU4Z8RusC4TuxSDFRHz76jLqyBIiqGpqGhV6L4E3nwszu3x+wAoU6F
 LUOQVCCw5oeOP7GAPxIQLAoMgc94e8SrrLDVqEocVVv9nUcLaAjsLQ9K1R9x8NOo
X-Gm-Gg: AZFdTZeJ+Z5K8QT29Z9kyG7kwPj5zQjR3crQ9DAQ6556qLC24zbAMnFTSo3/FEBpp7/
 iH1dghakkNyLNyL3dVIULZXFfrZvxt5BIRWwSjwH2jSU6v4oCgo9SdzuttuddsOTzAib54m1cKO
 75a51+kXG7BM7I3/XTGXTVFQoYM3bqLkyl9Gs/5BOWK3n59qqUVZXzQx0sFmuxXWssK/KfT2yg0
 i1HwSAEycUdDXgBCxANVxE26rukfoRlvhXwX10vflMLENFld1cE0gW9C4wdN0/s+mfmn+R2pFYL
 szGjEgcLc+i/7AJF1E2Z9RjZxq/4QMQxPNRxdT6Xk1tfjAdqHqC9bcSGTKYYqSezW+hiPsHpKef
 hmeBfK8FKsPztAbcPh4NC2ghPp6NuzHtvaCzI19CFgneu1UTSmF+bcTN7J9RL0IUu+zW6Gsh6/7
 M/LRJLioX2wW/4QGuKJDStz8BPM+PDq9k1EJYeJPTy4H+D9sbHYC0duPKkKCx7bkk3oy/TQukY1
 fngbHc/sMAu4Xd06EEzy1bMFbnHwdhxF8OqgVsSwtUIF/1mAaouFOFh5QkFRwZvoMMd9vQDlpRs
 ctLMR5LzXXUaNRNsnVEwjWIsO/qn3RcP8DS4hFQ7LxKx1PdikMQpT8kRAcvhqa+rB0FxYP/n/Y2
 1RChAZ/sqLajpo5PgQGx9acmr0ea2Jkc=
X-Received: by 2002:a05:6a20:3808:b0:40a:56b8:2555 with SMTP id
 adf61e73a8af0-40f7af1a105mr6055552637.40.1796139796428; 
 Tue, 01 Dec 2026 07:43:16 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 41be03b00d2f7-cde6cea7c29sm20100069a12.1.2026.12.01.07.43.15
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 07:43:15 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Subject: [PATCH 0/3] hw/m68k: Convert ColdFire and NeXT devices to
 Resettable interface
Date: Tue, 01 Dec 2026 15:43:11 +0000
Message-Id: <20261201-m68k-resettable-v1-0-53dca9f2a7b8@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQqDMBBG4avIrBswodrgVaSLGH/ttGpLJhVBv
 LtRl9/ivZUEgSFUZSsFzCz8nRL0LSP/clMPxW0ymdyU2uRajaX9qABBjK4ZoLq7Lpzx1tv2Qan
 6BXS8nMf6eVn+zRs+Hhvath1MWGFZcwAAAA==
X-Change-ID: 20261201-m68k-resettable-f415a2c8c8d7
To: qemu-devel@nongnu.org
Cc: Thomas Huth <th.huth+qemu@posteo.eu>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::431;
 envelope-from=aleszlucero@gmail.com; helo=mail-pf1-x431.google.com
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Convert the remaining devices in hw/m68k/ (MCF5206 MBAR, MCF INTC, and
NeXT keyboard) away from the deprecated device_class_set_legacy_reset()
wrapper to the ResettableClass interface (hold phase), moving towards
removing the legacy_reset callback from DeviceClass once all callers are
migrated (as noted in include/hw/core/qdev.h).

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
Oscar Alejandro Sánchez Lucero (3):
      hw/m68k/mcf5206: Convert to Resettable interface
      hw/m68k/mcf_intc: Convert to Resettable interface
      hw/m68k/next-kbd: Convert to Resettable interface

 hw/m68k/mcf5206.c  | 7 ++++---
 hw/m68k/mcf_intc.c | 7 ++++---
 hw/m68k/next-kbd.c | 7 ++++---
 3 files changed, 12 insertions(+), 9 deletions(-)
---
base-commit: 9751c62358073580cbf330a4df22077a7c6a407c
change-id: 20261201-m68k-resettable-f415a2c8c8d7

Best regards,
--  
Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>


