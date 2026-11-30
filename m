Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BFD3606A327
	for <qemu-devel@archiver.kernel.org>; Mon, 30 Nov 2026 18:34:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MqQk0cQH
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xY6Co-00072U-E9; Mon, 30 Nov 2026 13:34:26 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xY6CL-0006jo-C2
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 13:34:00 -0500
Received: from mail-pf1-x42b.google.com ([2607:f8b0:4864:20::42b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xY6CJ-0008If-9D
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 13:33:56 -0500
Received: by mail-pf1-x42b.google.com with SMTP id
 d2e1a72fcca58-8b5a6f2f27fso4089727b3a.3
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 10:33:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796063633; x=1796668433; darn=nongnu.org;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=adhhdIchrzYnMH8JPlgistSpCgfZq/dfh3R2QNBODxQ=;
 b=MqQk0cQH/niYssQ4cCUXsKBqW4MX22EjzspQH+eZDzD0uJmpebK9K1lLQ2gR5IoXMk
 0QCYbED8UlcBQPiQC+wq9Mj+IdHgB0IHETdGap0Apwb+oaPYvZuETRzmHvx515JRSH4u
 hck6TFhfA8ArUVGC9n+dqO5w/MCoke8R/ezcRVshjygDpqSZ+3Tv5bSHDIUDNwub6Lum
 cFYutIzV1ljrT7WhNCyEwyiTIZsG45cYavEEy0O035EinQMjBocR4g0oKuYgYahwNWnE
 D0k6aFwPK3Au0i8Jux34PTh0k3nzlAie9VHSx9sghgUG/Ia32XU0xeIIvCInuboDywx7
 hU4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796063633; x=1796668433;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=adhhdIchrzYnMH8JPlgistSpCgfZq/dfh3R2QNBODxQ=;
 b=lfgR3M8ejjoRA83VLdNpIXrsuZWwM2oABIACj9J66zqMMdpsHWCi5SpQ4LUGk3fUXD
 xhDNE8tQQG/LQbtK5VgGQi0eU8CJFaiLfZNIk26it0OM/Fb5/Hc3uqh6QLQU2nDrLcif
 V+HI2ef6U2f/1CgK8x0D7trGrscTKNyedG0A7Pf+p6VicX4T+Ea90P5qlfFNZ/Dvxiur
 b+88TeqNL5mPSvXEa8HUjNG8r0k9XmtFSy6Am0QrsPKUpESb0Xc7rXVP6QPcXJaJ+Cr1
 pKqms9R7s4y7Bn9XVDIWym+3QEBozTdhai1zg1sSY/KC/b2p7DbdNLuXdic6zXGqCZcO
 bRYw==
X-Gm-Message-State: APuU4Z8IkxQfuyrR3DmRMk7MWFwJRuCGW5B9eHVpUl1f6ORSGpsI78Ih
 S/CEbaS//n0sDdug0Or1KGU8A8oZREKynSGPu8dDczi8PdmSW8Uo7E69
X-Gm-Gg: AZFdTZfWUVuW4xiPARu0QSUppCi+vGc9vYI8g2ArtU5BOcpt9+tFuJctmfTkAbMVwoe
 oDd/14KCSW4R5qCwEzwy4ElrLAII5t7Hi+XjQJtDaBTR5nzua03N9FNKgHPG5xS8fyPhMvK5VYX
 4MZtv7CkTlTCZRgVp02nd4XOPmC8nvwKdqcK7QtSh23Z7EK8pKOU4kB0H7ua5sJxtM/vGBHVkw5
 Kr+TaWjE/qflsnoiFvmKNkJiFnXsN7HImh6+3OVuu7IXAQ4OgMRvkL4rax8boK0vSXV6Fp2YTDS
 0a0y6wSoxvJLxY+L+SzgJ0BVYI8ANhTJXy2y3kKyUqJIsL4vpg4RcJJ/cRvWX80poT7BaLMNfrX
 xk11GFbSQCoee1Vr60kCqhWNDLynF3Nl3Vw0rmdOLePvRT76g2J6cDrcLbH3jsD9o/iDCjhFZqI
 PNGsuz/8ukY/emnMxoCqMEyNaGv4rSMFXUBvf8iXyimeowfFiUIjUzuZvFBVsyjbpCLEvBUyDkC
 uLdC+6VAE36DJ2IwFJbDTzMdm4w9WUABlAiHrFuaH88ZDqmRfC9s4ijCy4uh/hXKEbyaHotgTi4
 fotMIfaD2n7sYB3LfQTcpuyhR+tGQ4JnPtKPRZod42NNqth+ZDhIKDEVKO7h64mzBUhMKSLJn8q
 BovhlnQg/4ZBPmPb6aHnZbvf2kAZJdVo=
X-Received: by 2002:a05:6a20:e347:b0:3fa:63d2:4aa6 with SMTP id
 adf61e73a8af0-4014d45eee1mr37814679637.36.1796063633173; 
 Mon, 30 Nov 2026 10:33:53 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 41be03b00d2f7-ce0ea3d3402sm2667832a12.14.2026.11.30.10.33.52
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 10:33:52 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Subject: [PATCH 0/2] hw/hyperv: Convert Hyper-V devices to Resettable interface
Date: Mon, 30 Nov 2026 18:33:45 +0000
Message-Id: <20261130-hyperv-resettable-v1-0-bc96d292edaa@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMywqDMBBG4VeRWTdg4gXxVaQLjb86pajMRGkR3
 72pLr/FOQcphKFUJwcJdlZe5gj7SMhP7TzCcB9NLnWltVlqpu8K2Y1AEULbvWGKPC98ZTPfu4p
 itwoG/lzP5nlbt+4FH/4jOs8fdjLUtHUAAAA=
X-Change-ID: 20261130-hyperv-resettable-5445c813cd28
To: qemu-devel@nongnu.org
Cc: "Maciej S. Szmigiero" <maciej.szmigiero@oracle.com>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::42b;
 envelope-from=aleszlucero@gmail.com; helo=mail-pf1-x42b.google.com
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

Convert the remaining Hyper-V device models in hw/hyperv/ (hyperv-synic
and vmbus-device) from the transitional device_class_set_legacy_reset()
wrapper to the ResettableClass interface (hold phase), moving towards
removing the legacy_reset callback from DeviceClass once all callers are
migrated (as noted in include/hw/core/qdev.h).

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
Oscar Alejandro Sánchez Lucero (2):
      hw/hyperv/hyperv: Convert to Resettable interface
      hw/hyperv/vmbus: Convert to Resettable interface

 hw/hyperv/hyperv.c | 6 +++---
 hw/hyperv/vmbus.c  | 6 +++---
 2 files changed, 6 insertions(+), 6 deletions(-)
---
base-commit: 9751c62358073580cbf330a4df22077a7c6a407c
change-id: 20261130-hyperv-resettable-5445c813cd28

Best regards,
--  
Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>


