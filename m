Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1601606A333
	for <qemu-devel@archiver.kernel.org>; Fri,  4 Dec 2026 05:36:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fDZTadHs
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZLx1-00011X-HM; Fri, 04 Dec 2026 00:35:19 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xZLwn-0000wn-TU
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 00:35:06 -0500
Received: from mail-pf1-x432.google.com ([2607:f8b0:4864:20::432])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xZLwm-0001w6-Dy
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 00:35:05 -0500
Received: by mail-pf1-x432.google.com with SMTP id
 d2e1a72fcca58-8b66d1a08ccso433684b3a.1
 for <qemu-devel@nongnu.org>; Thu, 03 Dec 2026 21:35:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796362503; x=1796967303; darn=nongnu.org;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=f0C5N3iwpKsK5+OpbNHALVYzCIkFk0kLelQt9VdFpMk=;
 b=fDZTadHsgxMtSSD1BFWclrUO3kY0JNziNcRdGUDqB5gFaXMV2jNjmpSj5MAzZFkJG+
 LWYY30yW58Jd08+CrYOBK3/qGHmRxBKSJaEtkvgWvDo8r5d1zceb7ynZgZ0OcAT23RzP
 YmkGorhSjWENctvPUSeVDFm9n57Cbtr0RgnqYUFWX6z8noWR885lrrouLiQSMwRAjzgv
 pNG7FD1SfBpekGSlkxPEbhCltufSjtJbwHxJyR+th2n2sy5ow3Fz+uLvRFEdSHLqm0Ol
 baYuC1QSWhmtLU4TfVbejAZXwaTTKX7Ek/u7reGHcm4Lyv7uKE8HO85q+t1wndEO5O+6
 mQsw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796362503; x=1796967303;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=f0C5N3iwpKsK5+OpbNHALVYzCIkFk0kLelQt9VdFpMk=;
 b=mGOwXneCZCilmqmlnyqkq3QuZ1UzkcApYK9i2i5c7VT8wvuz5YK4lIfr6gpzAZnKvd
 jXIG0RVjiQbYfs8bzciMIZDXGADdBfVKOtEhV/ZwDxQUP1lyx9XRdBRCsn2KkoxZ66He
 gBVQI5vrEzIXxyss2fI5iFzw4idM79E4VEdtao4K7KPyMWugpqwIazixbb0YiIpUmXGf
 EMo6QJ0uUw30ot/aupqZIImpYxZk81iNZbZl6yIE34FkAeDyDIvm8p0pkoJEwhLalr1Q
 RpjYyH8wac8fQ2uBlgfn9arpHFVCjY6p6hHymjiEWODAyQvF1fPn88n3d5wHZTfjpG5S
 sNzQ==
X-Gm-Message-State: APuU4Z8v+G3vGK+aRd0pFSac4ClnidZwM/qxip0GvV0YfhDnfcPloyPq
 qb149VS1FfyQRXyhF9AJI9KTou4oTA4uPKB/tqmR6BtHo6gnsTR3blY9
X-Gm-Gg: AZFdTZd4zRCIKvUiYGHwVbQKhxkm9RexpmG0FJisHJGHV1bl0RbyAzcKTVYgiyAXtnW
 mCDXI4rDKcLrUpUWF1+RVBElELDgyDUYotCIerR2XmCdmZReaWYIIxNE71bVra2p7YmIbelLnB9
 zMS7/U44Px/eKUTq0+wkYM/DeesZxxLY1FNC6td0WGbbhEnD1XidaVy7fTc6eZVTeDr3B8lY4IT
 nNilIg+GfTyssAk1LNxRcUHaNyG0A/0JPM/5xk9PFTc6hXVsMjcXB/yiR2TIsqLE6G41PA9AcEa
 7LAlawQSTBVFGwIO14JDL6dej85trLtBHHKHMWqzojG5Hx+/hELbiK/7YXw4emHCB3GwKoL0UpD
 eVTG46gtJjSF9NUyMHDGQSlnvFohkkIKh6ZtrdH8IPIblO0qtRUxmCz7G9RqUYaemoBm+JJYZ9f
 jILuca5vYt8QjL80ZwbYRatHJ/9d/9vLbTdxZ7Fk7x4pT/5vzK7uiBnOIYoVbRK29BfN1a+toNU
 foLfmF1MwzxFFccMcvjbQDM5d96bPUejOrjJ0PgkVuzoCNzgzImxv+wNj8Bh5/oG8AZIe/FckTa
 AspiMjYnNQp+iEXXn252H7i6lNgFME4kGcqlLAJHpb0YWsFy8GYeezq1zOQN8FeivumMOZspHqb
 gZbZlZUlQ3sU7fAZF4jEf1R4r8W3CSN3vXV9Kt0lK2IyyOfSyWZJ2
X-Received: by 2002:a05:6a00:3906:b0:8dd:171c:77b9 with SMTP id
 d2e1a72fcca58-8de2deefe4amr1143811b3a.45.1796362502829; 
 Thu, 03 Dec 2026 21:35:02 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8de130a15e5sm745029b3a.40.2026.12.03.21.35.02
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 21:35:02 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Subject: [PATCH 0/7] hw/misc: Convert RISC-V, MIPS, and Microsemi devices
 to Resettable
Date: Fri, 04 Dec 2026 05:34:55 +0000
Message-Id: <20261204-misc-resettable-riscv-mips-v1-0-76f33ab672c5@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQ6CQAxG4auQrm0yDEiIVzEuYPjRGkXSjsSEc
 HeqLr+3eCsZVGB0KlZSLGLymhzloaB066YrWAY3xRCbMoaan2KJFYacu/4BVvfidTZuqjTEcKz
 aMLbkg1kxyuc3P1/+tnd/R8rfI23bDjtsuxR+AAAA
X-Change-ID: 20261204-misc-resettable-riscv-mips-63cd205380f8
To: qemu-devel@nongnu.org
Cc: Alistair Francis <alistair.francis@wdc.com>, 
 Palmer Dabbelt <palmer@dabbelt.com>, qemu-riscv@nongnu.org, 
 =?utf-8?q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>, 
 Jiaxun Yang <jiaxun.yang@flygoat.com>, 
 Subbaraya Sundeep <sundeep.lkml@gmail.com>, 
 Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::432;
 envelope-from=aleszlucero@gmail.com; helo=mail-pf1-x432.google.com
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Convert RISC-V, MIPS, and Microsemi SmartFusion2 peripheral devices in
hw/misc/ from the deprecated device_class_set_legacy_reset() API to the
three-phase Resettable interface by implementing the hold phase.

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
Oscar Alejandro Sánchez Lucero (7):
      hw/misc/riscv_cmgcr: Convert to Resettable interface
      hw/misc/sifive_e_aon: Convert to Resettable interface
      hw/misc/sifive_u_prci: Convert to Resettable interface
      hw/misc/mips_cmgcr: Convert to Resettable interface
      hw/misc/mips_cpc: Convert to Resettable interface
      hw/misc/mips_itu: Convert to Resettable interface
      hw/misc/msf2-sysreg: Convert to Resettable interface

 hw/misc/mips_cmgcr.c    | 7 ++++---
 hw/misc/mips_cpc.c      | 7 ++++---
 hw/misc/mips_itu.c      | 7 ++++---
 hw/misc/msf2-sysreg.c   | 7 ++++---
 hw/misc/riscv_cmgcr.c   | 7 ++++---
 hw/misc/sifive_e_aon.c  | 7 ++++---
 hw/misc/sifive_u_prci.c | 7 ++++---
 7 files changed, 28 insertions(+), 21 deletions(-)
---
base-commit: f210851c088e477e9b79fa906b60c4f15a8bb011
change-id: 20261204-misc-resettable-riscv-mips-63cd205380f8

Best regards,
--  
Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>


