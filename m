Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20FB8606A327
	for <qemu-devel@archiver.kernel.org>; Mon, 14 Dec 2026 06:26:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rM4Rn50E
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xczVs-00066T-CA; Mon, 14 Dec 2026 01:26:20 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <q1969730106@gmail.com>)
 id 1xczVl-00062q-DA
 for qemu-devel@nongnu.org; Mon, 14 Dec 2026 01:26:14 -0500
Received: from mail-dl1-x122c.google.com ([2607:f8b0:4864:20::122c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <q1969730106@gmail.com>)
 id 1xczVi-0000Tm-I0
 for qemu-devel@nongnu.org; Mon, 14 Dec 2026 01:26:13 -0500
Received: by mail-dl1-x122c.google.com with SMTP id
 a92af1059eb24-15ea896ddc8so3925303c88.0
 for <qemu-devel@nongnu.org>; Sun, 13 Dec 2026 22:26:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797229567; x=1797834367; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:sender:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=13QzywOKDUt5pQfdH8VUyclvSXdwfUqkkQQX+zrkf5E=;
 b=rM4Rn50EOdJ3usqQ6hTjq4dVu8nP2+gfSbc/K25CzbWZuEcbuJE+2CleEsDbg+VRKG
 Mdk4yQrCqZ9c9nRYpMwKxEDrMwIA9KB0ZYB79waVuwd+6Cmh0+8paOe+oncs+6V5XUIC
 tn0t6g+xwM9fP+8zDvUidQB5XPP6h1hl2KC/b86dJqB/q4mgW/LX8OmRub9lAOuB6DFh
 3MdqUIfSth8zLXP72f3BbF7Ldhv0C3jQcqbAoTxCvclBYeUlGgSedabxKxNqa/LBYUj+
 Ol4PDQLV7mJEn1F/5YaWahOj/PFvhP1NjYTSUmjPCnpM3KDieV/GLxmqHYFCInhoMkkH
 1nTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797229567; x=1797834367;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:sender:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=13QzywOKDUt5pQfdH8VUyclvSXdwfUqkkQQX+zrkf5E=;
 b=eiHEaWUgh6HbMzAGrZO58vFvFuHpj8apM/rBHf/QX7bcCZz/PcDZDHEfljWm55LINo
 01GGahXTJOmTTzvBm2hhANRU1/xDJV5h4+0+ooAi8WLtDxKZxDmgcNCbVoFyQtu3Jknw
 ba5CYdXRWHhDlVcLvhAj4mE2QqevSg/gUAnUG2EQSuT3Vdrbx1Q6MzbCoDDOxlZYaP2O
 K1RGjLp11SIaBa10WHM4MrL/E9py4UOqQGUBnlsXPlyOXmrpiIq0DDsbe81QAy1IecSF
 B1J1ETcOaPDf7PqFswGVwiKDMUdI67iYBhYgjXCppi4hIwyKdnWCjmX1DYozyyzUVSNH
 982Q==
X-Gm-Message-State: APuU4Z+k+w5LZmep30Z09zr9WSbcSOEjgOfngsLGp9BOyK9TP4LY6GyK
 OqNZfSmk5kTFecqJWB4qgyimhYt15l10S9n/iVKfUUZfE4FZ8WNE0IAnNbwzoCZMrOA=
X-Gm-Gg: AZFdTZd2njRmtvFB+RNbZVZsNLX2ALMS1RfB2QrCKVFKPuTqULo16DiGXsJrOyVmEVT
 UC3wclBGVTiUsMjjOUaWxBn4aAWv1ujNclBKAgaAsuw1ah5ivyRrubERimmxN5EM8hlcunDBJTt
 LO61FAHyWVpYI1pDEbZOhp/UMbJ3JOSwNhdiuoVAqKM+9XDt5AV8RDa9qGpQntZ1aaZvGzumfBn
 yFjtqBUCI0//OAwiQAuZCQzeH8Ughg4oJ5tSbvfBPj5niaDMtHL5vWLlmsRrjGeDEZmPfWuet2G
 oNWHAD1KEPsmnPkZeqrzavanLWpJh+C/6RIGdxt/39D+pa1Mf0wiHjhFX5g/4D1taCQwEa97af0
 cXzx+e2SSx6SA9dVikakfONWsLcvdTLr7HNwmV/xrn1z7PKDkzQkJNW9l0ahLSsHPOQ28yRmHfZ
 VvZJdzGAUm7z1NEx8m8hKhtACcQysudMUGl2IhqHd9GDOCkWBd5TlY5i8yZKVNgldE3wk353vk+
 IVb4KqJV/+X+JbMS/q2U5tNHXNaKvus1nBplmdZXXSY2dKTsso8LkgkAq/NXHbmjED3179OIcZI
 rcF7uUDtrrndBPK+xSOIXvWHyq2nhRjGe4NaHfldG0ywFBO9MBnv
X-Received: by 2002:a05:7022:f684:b0:1b5:b9a4:803a with SMTP id
 a92af1059eb24-1b6252bb8efmr6319179c88.26.1797229567383; 
 Sun, 13 Dec 2026 22:26:07 -0800 (PST)
Received: from [127.0.1.1] ([144.225.124.35]) by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1b622149410sm19813620c88.10.2026.12.13.22.26.06
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 13 Dec 2026 22:26:07 -0800 (PST)
From: Wei Zhang <q1969730106@gmail.com>
To: qemu-devel@nongnu.org
Cc: qemu-arm@nongnu.org, Peter Maydell <peter.maydell@linaro.org>
Subject: [PATCH] hw/intc/arm_gic: Pass physical CPU id in gic_do_hyp_write()
Date: Mon, 14 Dec 2026 06:26:04 +0000
Message-ID: <20261214062604.5171-1-q1969730106@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::122c;
 envelope-from=q1969730106@gmail.com; helo=mail-dl1-x122c.google.com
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_INVALID,DKIM_SIGNED,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

gic_do_hyp_write() passes id + GIC_NCPU to gic_hyp_write(), even though
gic_hyp_write() expects a physical CPU index (0 .. GIC_NCPU - 1),
indexes s->h_hcr[cpu], s->h_apr[cpu], and s->h_lr[lr_idx][cpu] directly,
and computes vcpu = cpu + GIC_NCPU internally.

As a result, writes through processor-specific GICH windows offset into
the next list register (GICH_LR<n> lands in GICH_LR<n+1>) and access
other per-CPU GICH arrays out of bounds.

Pass id directly, matching gic_do_hyp_read().

Resolves: https://gitlab.com/qemu-project/qemu/-/issues/5171
Signed-off-by: Wei Zhang <q1969730106@gmail.com>
---
 hw/intc/arm_gic.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/hw/intc/arm_gic.c b/hw/intc/arm_gic.c
index 0236f45..e15a48c 100644
--- a/hw/intc/arm_gic.c
+++ b/hw/intc/arm_gic.c
@@ -2054,7 +2054,7 @@ static MemTxResult gic_do_hyp_write(void *opaque, hwaddr addr,
     GICState *s = *backref;
     int id = (backref - s->backref);
 
-    return gic_hyp_write(s, id + GIC_NCPU, addr, value, attrs);
+    return gic_hyp_write(s, id, addr, value, attrs);
 
 }
 
-- 
2.43.0



