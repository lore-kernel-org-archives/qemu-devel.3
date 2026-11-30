Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43F90606A320
	for <qemu-devel@archiver.kernel.org>; Mon, 30 Nov 2026 17:41:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IzQJ/fup
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xY5Lv-0003Wi-SH; Mon, 30 Nov 2026 12:39:48 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xY5Lo-0003MG-IC
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 12:39:40 -0500
Received: from mail-pj1-x102c.google.com ([2607:f8b0:4864:20::102c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xY5Lk-0005kx-Vq
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 12:39:39 -0500
Received: by mail-pj1-x102c.google.com with SMTP id
 98e67ed59e1d1-3b520f1604fso1832831a91.2
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 09:39:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796060371; x=1796665171; darn=nongnu.org;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=607295KDvOPwr/Y9gVM4araXUoI084e61svO947x+Qw=;
 b=IzQJ/fup0RipkaLN7nkAXonyjnovPim/B0cah1ikX4Ivlte+PjFmvukj91ANtr3uTQ
 U81Ub15iUO1ADeTjit7r1BwLaXPX8vEsxpBv4dRzkjW62MLSQ5hjflfA3ogrmpmlArOc
 PWI8vC5RLcVVE/WIsIFZn8/MH0f9AOLqc/6bvtPJswH3ZtcWm7jPkOl7suWhf+g97vkR
 rle9Eayvs9A3oKtRR4IuBWMU+tQXq0F6Wh2ba9jXCNdpIP6aiknNQcbEXfftQ3zzgmOJ
 /9hcapGmBFcDMj5004EhcsuZT4D9z9Cprq8rHU8VGs5Dd3xl4nf9BFJ97qd2uTl+JwyY
 82dQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796060371; x=1796665171;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=607295KDvOPwr/Y9gVM4araXUoI084e61svO947x+Qw=;
 b=NINnUxiFOFZyc4SZ4MOQa4ChTMh15zYEw7C5MOhNLNcvCcqPnJmTbl7e+j0FQgDAVv
 3bSGatVEuAWiGgLvCtbGWLWkK5T59RJTghPkMIfo6jk+eTlAYBWdxCJVFre7B1nyFT10
 3jtwvvFulLSIoKcnA3f4cb+Jpye7T9/yQTWlp91mKLK+JtcujctcQdcpl8RKn6xXt80+
 tDPVXZKCMWG0HXKee+t/QiTYOcji0rymktJNZOp1nHvNxbhwZ0k4gb/WpDqADcpy0Erb
 MgGk+RJCompjUaoooTa1n6bqBGteLwu1qqN2hOjk3n2iyrQkAlR0Ls+MTYu1PU/TPPSP
 el4A==
X-Gm-Message-State: APuU4Z++SIQ8XIduz0fx3uiO3e6p+E3EDByr0a0+UXQALpPKmjPn2Br7
 kdchphqKlRFvXhEv8XOlZsXRKtcS3JUalTzb8UzBdBuW1KRidoyh8E1vMOq+1Mjk
X-Gm-Gg: AZFdTZd3t4bK+QC/04Cs4wkZVokjkOn4vMrMv6eJdrC6e4lTYYztH8LsNNX9pu8srJn
 wEzvqLmrPcMcDLnraT6/MmPeEWGbeHXviW1nWOWo971foXds0OEOO/lE8HOGS+uDyaOfOoy/Zm8
 tSkQaa9FhuO25t65/zbHm/f0nAR+cPyRwylUUoXqSnokUqLBMXSdgXwqeMpdwwCLJ5eGajqc4c3
 9mAKYwWjnGv8XUtsIxbsl9YYstX1frp8orbfEFmNqpv3KreFEdwiV5HqSYHhumX5kopBslBOVlR
 uWGGgE7Fsg0BfPP1G1rTbHvzXjH6EjLLqJTkAryTG+XqkDlRfIic3ZR4txrWWbictpcwbk+0JCy
 cyZUNgQXsd0Kr0oTkg3i09Io11a/UOVQcjK1Vjvs1dy/2Rk7P/FAKwQM0v8zE3yrBFeblaLeLhB
 OxQ1M0xz5wrUDxHvgut2RYvCTU0ozKw5eJoULgEBWjnTqMYTVEc3P9Cvz+0hMgNCgZ/b/JzS5T8
 PAyweP7XSm592q1QK8NcQSUj5kOOee7r3KkZL194mdQvaINv6xK6P0sNmAuKW1N9EkbMHU3+o/y
 TYHYIBdG2CccxQxe5VZr6wDIHV92yZ8CYYwN1fY3o069JM425xo+r5QJiNEbKlznzoBxVxPvtdR
 GoId4aXJnv3Ppe+7yYb92mMlqKm+67OI=
X-Received: by 2002:a17:90b:2e4b:b0:3b4:12a9:2d8 with SMTP id
 98e67ed59e1d1-3b41c7c227amr34643382a91.2.1796060371530; 
 Mon, 30 Nov 2026 09:39:31 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b405ffa98esm56117068a91.17.2026.11.30.09.39.30
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 09:39:30 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Subject: [PATCH 0/9] hw/ide: Convert IDE/AHCI devices to Resettable interface
Date: Mon, 30 Nov 2026 17:38:47 +0000
Message-Id: <20261130-ide-resettable-v1-0-b4601db78a8d@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMSwqDMBRG4a3IHTeQ+EjBrUgHmvy2t4hKbhRB3
 LtRh9/gnJ0EgSFUZzsFrCw8jQnmlZH7teMXin0y5Tq3xhQ6ESpAEGPbDVDOvLWvbGWtLylFc0D
 P2z1sPo9l6f5w8brQcZwFK6XZcgAAAA==
X-Change-ID: 20261130-ide-resettable-c170d56566d4
To: qemu-devel@nongnu.org
Cc: John Snow <jsnow@redhat.com>, "Denis V. Lunev" <den@openvz.org>, 
 qemu-block@nongnu.org, BALATON Zoltan <balaton@eik.bme.hu>, 
 qemu-ppc@nongnu.org, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::102c;
 envelope-from=aleszlucero@gmail.com; helo=mail-pj1-x102c.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Convert the remaining IDE and AHCI device models in hw/ide/ from the
transitional device_class_set_legacy_reset() wrapper to the
ResettableClass interface (hold phase), moving towards removing the
legacy_reset callback from DeviceClass once all callers are migrated
(as noted in include/hw/core/qdev.h).

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
Oscar Alejandro Sánchez Lucero (9):
      hw/ide/ahci-sysbus: Convert to Resettable interface
      hw/ide/cmd646: Convert to Resettable interface
      hw/ide/ich: Convert to Resettable interface
      hw/ide/isa: Convert to Resettable interface
      hw/ide/macio: Convert to Resettable interface
      hw/ide/mmio: Convert to Resettable interface
      hw/ide/piix: Convert to Resettable interface
      hw/ide/sii3112: Convert to Resettable interface
      hw/ide/via: Convert to Resettable interface

 hw/ide/ahci-sysbus.c | 6 +++---
 hw/ide/cmd646.c      | 6 +++---
 hw/ide/ich.c         | 6 +++---
 hw/ide/isa.c         | 6 +++---
 hw/ide/macio.c       | 6 +++---
 hw/ide/mmio.c        | 6 +++---
 hw/ide/piix.c        | 8 ++++----
 hw/ide/sii3112.c     | 6 +++---
 hw/ide/via.c         | 8 ++++----
 9 files changed, 29 insertions(+), 29 deletions(-)
---
base-commit: 9751c62358073580cbf330a4df22077a7c6a407c
change-id: 20261130-ide-resettable-c170d56566d4

Best regards,
--  
Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>


