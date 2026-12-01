Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67FFE606A31A
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 18:28:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ehhd90z2
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYSZd-0007Nb-1H; Tue, 01 Dec 2026 13:27:29 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYSZb-0007MO-8e
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 13:27:27 -0500
Received: from mail-pj1-x1031.google.com ([2607:f8b0:4864:20::1031])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYSZX-0002hZ-9q
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 13:27:25 -0500
Received: by mail-pj1-x1031.google.com with SMTP id
 98e67ed59e1d1-3b4cd193b50so4238366a91.1
 for <qemu-devel@nongnu.org>; Tue, 01 Dec 2026 10:27:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796149641; x=1796754441; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=W1Gt2qKqGgmWLy8cEoTkf42FEfJXNXPyY3v6XFgDacc=;
 b=ehhd90z25GApL/7jNdWGF3zRIhcMbbATauxp/BW6Je7ZIfk0cJja1rkKVNfTxBdmaC
 LvcpR6Ye+Xhw48w3eKem02BiPg1YcUG+Y8aJ1D++fwDxVTwriivMYGxqP4vyQ89KLvXF
 Xb9PrW9WcevsGEjVCsIajg6+uSA29w6iLwJdNB9nWIs3uYT/0WuE5UykFF94bNY0MMrB
 yVLda+DEYDzCDossCqYyd4jlierkH7K9y4Z6ecMv+RvsIq1ZhGr+4xUAoznxqJmPsZk1
 Snjg04/lB7Jk+nullIHvA+0LSczHGITg3wR4zspztAjunBtPe5elEF1UybHzCEWTeBGK
 upzQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796149641; x=1796754441;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=W1Gt2qKqGgmWLy8cEoTkf42FEfJXNXPyY3v6XFgDacc=;
 b=utT3a//7J7+owN7Oa5MzHCC39eVJ2b6WBatcMrQLcbMfNaGOVbKfLIorGFGF5/rkS5
 pselqtNonNYy5iL19XY3AeJetVZDYrVmsL7VCjkv4wu4QWW3Q4Jb8609g5WQViAWTsOv
 N6q0JHhHcBf1OPBfExj0vCWx2UIiYzukJWmfH6itSEhWI+27Zvdjply7WuWB9zO1zzG0
 g246Icxf+39EosomIUvjFqzT93I7HJbF+bFCIAnFG2gFMzVjW2obzagTr4wCaRu+ENHB
 jR0fO2gNJ6SvL9oUfW5VHNoMwwFGY/bCunaFh/YZnhK/L5gf+CgzEoWFuc48yEXOxz6u
 rZZg==
X-Gm-Message-State: APuU4Z+kqnjg7lErYYW/EufECGcRuSvXPONSX67M+GQMT2X68TT2pcjQ
 8SUCoNvpzzaG2HQ4p3JVUM/UURxDiX2xcQrvSIAiYPWp92A1R9TOFGzl
X-Gm-Gg: AZFdTZeoyciuys9/QNwFuqajgZsmcVYxUWK8dvKrD0c73RZ3pt5J6tN4SD22fFWDqal
 YzfE/wsMQ0WScJhP0ujUA0qshyxmFYTrYagnk62rDNgB7gyQeu86FkzqnpvfHBBVsLTCm6lkvAG
 afvyLnlRGHZeNV/KlxzOI6sMCG8qGfI/In8Qw/1iMZeVhxWiAnJgnB3MBaGfqc62T+4GqCSG4qN
 wlD98yHFHs3J/chT8jLrvmjZ6t6LU0EEvpGY4oDUPZ4/W73NhxKp8p0nuKP1LOXlmIfIAp+sh53
 a//YJkmEpIFg07wcva0t+2PJaUCvqnMgP2FskyBs/+6u3RCHVJ3EbGtFTcjyQ9JWf1WgV/iZX0y
 wmB/YP7zzozm3U7dKlPvd+OomRLxA0bakjq3RbK5i9s/q7u+WT2MwcWcbyApNuJgTfNGcbc6nt+
 wfDAIrVYQugpXwyPCXlfLh6aKGj/+m5h8zO61iTBGFug11Zt+sHJY4mfbX0W2MUf3yecxv2ttMD
 +vEQAysTb4pyVYzh1spdVlTPIUfp72ZEnJoGcaABgIzT2wlfWELQ3FJQQefiWpXj2m59RV6EEoD
 TQbBniZSP4rRnff7EdN9iVjxlg1XDwZ92Q9+zZEBXJBQ1MZluSWzulZLl8HR+R6U4IyQLWO5qky
 Ow3B3ewCREmtfA+wgj6y5HKV+BPjb9so=
X-Received: by 2002:a17:90b:3d4d:b0:3a4:fe48:d410 with SMTP id
 98e67ed59e1d1-3b41c92cfe2mr36956883a91.30.1796149640552; 
 Tue, 01 Dec 2026 10:27:20 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b44b217a5bsm28981101a91.0.2026.12.01.10.27.19
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 10:27:20 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Tue, 01 Dec 2026 18:27:18 +0000
Subject: [PATCH 3/4] hw/i386/vapic: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261201-i386-resettable-v1-3-b814eea0bed1@gmail.com>
References: <20261201-i386-resettable-v1-0-b814eea0bed1@gmail.com>
In-Reply-To: <20261201-i386-resettable-v1-0-b814eea0bed1@gmail.com>
To: qemu-devel@nongnu.org
Cc: Alejandro Jimenez <alejandro.j.jimenez@oracle.com>, 
 Sairaj Kodilkar <sarunkod@amd.com>, Paolo Bonzini <pbonzini@redhat.com>, 
 Richard Henderson <richard.henderson@linaro.org>, 
 "Michael S. Tsirkin" <mst@redhat.com>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::1031;
 envelope-from=aleszlucero@gmail.com; helo=mail-pj1-x1031.google.com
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

Replace the deprecated device_class_set_legacy_reset() with the
Resettable interface by implementing the hold phase in
vapic_reset_hold().

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/i386/vapic.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/i386/vapic.c b/hw/i386/vapic.c
index 5c3911c..2a031fd 100644
--- a/hw/i386/vapic.c
+++ b/hw/i386/vapic.c
@@ -524,9 +524,9 @@ static void vapic_enable_tpr_reporting(bool enable)
     }
 }
 
-static void vapic_reset(DeviceState *dev)
+static void vapic_reset_hold(Object *obj, ResetType type)
 {
-    VAPICROMState *s = VAPIC(dev);
+    VAPICROMState *s = VAPIC(obj);
 
     s->state = VAPIC_INACTIVE;
     s->rom_state_paddr = 0;
@@ -880,8 +880,9 @@ static const VMStateDescription vmstate_vapic = {
 static void vapic_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
-    device_class_set_legacy_reset(dc, vapic_reset);
+    rc->phases.hold = vapic_reset_hold;
     dc->vmsd    = &vmstate_vapic;
     dc->realize = vapic_realize;
 }

-- 
2.53.0


