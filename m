Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1AB2F606A31C
	for <qemu-devel@archiver.kernel.org>; Mon, 30 Nov 2026 07:22:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vfuqfCy7
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xXvi5-0003R5-Cj; Mon, 30 Nov 2026 02:22:01 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xXvi0-0003NG-Vr
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 02:21:57 -0500
Received: from mail-pf1-x431.google.com ([2607:f8b0:4864:20::431])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xXvhz-0000hh-F4
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 02:21:56 -0500
Received: by mail-pf1-x431.google.com with SMTP id
 d2e1a72fcca58-8a070781f63so4719079b3a.1
 for <qemu-devel@nongnu.org>; Sun, 29 Nov 2026 23:21:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796023314; x=1796628114; darn=nongnu.org;
 h=cc:to:message-id:content-transfer-encoding:content-type
 :mime-version:subject:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=yyYG8xywF6u5gf3QMLGsBGg5wQYoHXV+KVAkECq9sR0=;
 b=vfuqfCy7i//GzP866a2V0uAcAaQqYC7bHe1o5pw2iEOhNtQaGfFGbQJnX6/fmTGHU/
 VjqulJkBsAIHw7OwalqgV+0u0vviWDFrHNLbDm1eWY5sH2+e948PPB2JFjkVfb7DiCFt
 /yNvsiH9z9ddRf0ADqAuoWXZwVvYEqP0AZfQy8feXUpvcpDc0jTfAm5oriTgMpQsnmzz
 Kw1AwXOyXOzcf+vFBPZu4xKV3zZpqJg0C8ZzL/4Pr3vycV7k7faXKKPoXKnCOi5paoT5
 XX6kAf2v/QBMiYmRX3PkIgJF+AtBcRgAm2u9MS/IKyv1vPvr+B50svSsKP7TMFhbPu19
 ILgw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796023314; x=1796628114;
 h=cc:to:message-id:content-transfer-encoding:content-type
 :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=yyYG8xywF6u5gf3QMLGsBGg5wQYoHXV+KVAkECq9sR0=;
 b=TDaf2x6NKN6wpjtTWRiffcDKDaLYQsIMehzvtwwCUzqoxyUKDPvU8EsTEg5WO7YdMX
 Ee4NyIMfSNrrFHcdCo4c0HI5cpg3au2PpqoS/LIatDAq9jV+iRtpzjfGQMLwsWDRUzsS
 edpoZdE4jq2bNfR5nuB9IBU5pY1b8gSuYEMFNZ2OwyX3gxk/tdB+pzLtzBSouN9hna+I
 Zs3SvjwKj5NjXXdb+N1GIfyW+96FcX/043WdiV4iKoNtf6ZbQwz2dvwne/cLO+8/n5Td
 vHIO87dWDzhWR2d/ZPiqKf/2Y7bDVsz2R14If1lG1PSKJhbmaMkP4p+xChBHTgB+yDZx
 nyOA==
X-Gm-Message-State: APuU4Z87F67MS70BFGV62YBaT7RH5SNB5EAJvtxdv7feYpyVcklYzih8
 J6CWwG8CgN6G/rE7PLtDgDRSD4CgK/hYy7xGfq8+xTIbmfem+oHmOHz4K2gbaayu
X-Gm-Gg: AZFdTZdyLTG5biI25KYb03dCVPXAAnibXQ9JGjWcf6ZOcqHs+gFLRL6Gur5nhLyGqhf
 rAmCfWImZkMQo48E+9mJymcHVv5sNZS+tvZptHUNm7zMJHnH4ApnrW+SevYSVSAswn9pWs3cVOT
 MYab7UpzB+q2iVgyackDdPtFT5gGk97qSDVRnbxIYU8toFl0UZNyw6CECYNT/Ou0yfPZgtOYDYz
 FGQpWbI2Y/RBuGFuiPu022uD20ZlYfBf/UVw+F7wQKpO11axfABAzCx5yUob3Qj0pIADNTZ+A8b
 SH3oxdDwLaOw3PEdTwzUKlEMWvTy2qZWjpI25FPHd2Gv2mSbJhHIw7yyd86Pt+szsLrHlK48J1s
 AkNfhJ3zjsn9J8flffNKqkV+pSFEgIAr7wxWCp5fNWz8khPx4epHO+dVKdbcTcwejrIeZVnWjas
 ecdNmcqkMnv1SUP/VICM20S6WrwUbmReXdNNWyql/mfqD3vZBGZ3BKrM75F2k3TZLkvbl8+lTLN
 B3MnOk+c6TjgtEvaSMr5D+XXR5pFKMufH5kRS3/Bj1nz/vQmim1gdnDhv6QHD4s+jtZHw7o4PjO
 r+8rvTvdQxPE5LwHEZaQPYY0mtL9NZe3FukcNHT6UBr8br4uInkMKk721MLkg7VUD86J8eQEsfy
 L2QYafJOFYrDeW6A7q2Ypg/XjTEeP1UidNvrou019WmVNHzFYMDbB
X-Received: by 2002:a05:6a21:60c3:b0:3f9:9114:8045 with SMTP id
 adf61e73a8af0-4014bc49dd2mr33615214637.43.1796023313595; 
 Sun, 29 Nov 2026 23:21:53 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 41be03b00d2f7-cde6cff4c1asm17229633a12.15.2026.11.29.23.21.52
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 29 Nov 2026 23:21:52 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Mon, 30 Nov 2026 07:21:42 +0000
Subject: [PATCH] hw/sparc64/sun4u: Drop redundant NULL check before
 qemu_set_irq()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261130-sun4u-qemu-set-irq-v1-1-1897caace653@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQ6CMBBG4auQWTMJBRTiVQiLij86JFTptISEc
 HerLL/FezspvEDplu3ksYrK2yWYPKPhZd0TLI9kKovyakxVsEZXR14wR1YEFr8wbNPWFqZt7IV
 S+PEYZftPu/60xvuEIfxOdBxf4sue1HYAAAA=
X-Change-ID: 20261130-sun4u-qemu-set-irq-ea784ae187a5
To: qemu-devel@nongnu.org
Cc: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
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

qemu_set_irq() already handles NULL irq pointers safely.

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/sparc64/sun4u.c | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/hw/sparc64/sun4u.c b/hw/sparc64/sun4u.c
index 1057c59..9ea806a 100644
--- a/hw/sparc64/sun4u.c
+++ b/hw/sparc64/sun4u.c
@@ -330,13 +330,10 @@ static const TypeInfo power_info = {
 static void ebus_isa_irq_handler(void *opaque, int n, int level)
 {
     EbusState *s = EBUS(opaque);
-    qemu_irq irq = s->isa_irqs_out[n];
 
     /* Pass ISA bus IRQs onto their gpio equivalent */
     trace_ebus_isa_irq_handler(n, level);
-    if (irq) {
-        qemu_set_irq(irq, level);
-    }
+    qemu_set_irq(s->isa_irqs_out[n], level);
 }
 
 /* EBUS (Eight bit bus) bridge */

---
base-commit: 9751c62358073580cbf330a4df22077a7c6a407c
change-id: 20261130-sun4u-qemu-set-irq-ea784ae187a5

Best regards,
--  
Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>


