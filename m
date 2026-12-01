Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DBF1606A33D
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 16:25:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wn6o1cgX
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYQeg-0001U4-92; Tue, 01 Dec 2026 11:24:34 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYQef-0001To-9V
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 11:24:33 -0500
Received: from mail-pf1-x434.google.com ([2607:f8b0:4864:20::434])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYQed-0005sX-IV
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 11:24:32 -0500
Received: by mail-pf1-x434.google.com with SMTP id
 d2e1a72fcca58-8a070781f63so5710031b3a.1
 for <qemu-devel@nongnu.org>; Tue, 01 Dec 2026 08:24:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796142270; x=1796747070; darn=nongnu.org;
 h=cc:to:message-id:content-transfer-encoding:content-type
 :mime-version:subject:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=VulZhvNUqIUoW0asVijyI9BPOwuec0MsCejSjNnIKjY=;
 b=wn6o1cgXF/YOBJ0g2yyiJPAJcyxcJpsuVJcOl9MzDwRSL+eVd+J9gs+0j01w39tjN9
 qsS2vM1w+HaclYm2RsJnSs3ULfX4h0w6gv/gT1Xsdg673Wq17L7E3DWkvBQ9VrCIH/a+
 2PcxHmRJUO0MU5qSPy7YXn058C4dAJQ0evsQ+ms5o2suP0KIQATd0QDDorYkBU6jJOqQ
 fMyr68vhhmxaPwugvumHn7i1VqvyAJY9pshM25f2pEEkCWCRxlk6x4rF/OUFYHYu0uiU
 OX2OfF/p7AMcVexou5BUWf88AENHAvUc7vTbVdCfZYeX10iJETmQcjASkKE/Sfj/bsWG
 Zn6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796142270; x=1796747070;
 h=cc:to:message-id:content-transfer-encoding:content-type
 :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=VulZhvNUqIUoW0asVijyI9BPOwuec0MsCejSjNnIKjY=;
 b=ZDlCqy5s2sU3LcziI29f1+wqtvyG2qrWs3I7uLWmUwnABcv7w56KotdRHUK1bveZF2
 P0Cjm6nb+LeZNIiqnVoEivauYlR7L+4a5Iyt+gS2b9laxAo1X2SnTyOu+40eZ9TB81nR
 k44F2RJoqkQuM8mxWh6tW3GeT5jTW3pCygFFa/0rLET4jvK07DPy0v0AregPRzaZfHId
 rgOeIGL7ZpuQKqBeSUvURNLhddKGWZ1GfWIlrS+gQ32Glvyzod9nSOPekhBiaOZGFY74
 VXysWDAElKu6QLnBmeUhyZY7pr+RiYTEfjvdpr+W3tJcJc1WCmcrxdNdX5xOwPTmbwQs
 FH8w==
X-Gm-Message-State: APuU4Z9N3orqb9FkHtenvpPLxBuYQN/zSBT6wx4fesdqor0lI/u3Ho3K
 K3jRrkyT3m2PVcREJUuXboW2ZstwtilZVFOoccW+QIjPY+Q6ll8A8/HlvVwUdJ8G
X-Gm-Gg: AZFdTZcBSG7VfOgbGl9Jg+jd/V/sXhm087cDtYcVc2Ko9WGyQoNM289SiPXxyXYJxre
 UyBG6pruFn4PfVllh+0Pc7m2abCyrPu8HbfXyOMVa7Wak2w5k3Uyy3xp5Kwsct8qBmlSzX0FNXP
 FW7xRugX4MBlB6CIKgT+8wLjL0M+SHHygYTKbrwy8zrdC/pWXdDQiFoWcxIq8MAtmoHCb3UN8oU
 F/VZtzpuosK4jIvw6FDyrs6ElpERB7AXWcp7+wYsb+rBihg0QM2GXc8edgvKG8UZblQP/jhQrng
 xMLSnChEd0qRUXw2augyJfvGQ79O51oe16T4iKdrbd+wCC4b2djr5CROVOHLFNA/F+9qhDM+a67
 I4Iw33ytKp6g4EogG3fmiYswO5SiJiCQ005+DACTBoDQY2zGFB3B9PscL1LeOHLlXdOhKmbVbp9
 npwWu/w43qerzNqNjW4FUbhtRk0w7vrkc8PIKqVKzrSN+TY19hKhr3+veBDI9werPN0L1B2YAXb
 HUttSPTrV9H+NOi6TysC6O1pZEjvDzVuEjCWVfm5yZ9wYxLpWDfgvaLkgMBx+n8Le81W04e9CWf
 6H/v6cP4DSUgGERfoTsCgOLRYABbUjxtJlh4mM4fut7Nup1zQcVh02ylWlVtn0LPp/CWuwkcEAH
 /zAi7srDY25JBFuxZdihRMf2z9xxKUjmiOH5xA++ddM433ezfQ8bK
X-Received: by 2002:a05:6a00:2d06:b0:8a5:cd1a:218c with SMTP id
 d2e1a72fcca58-8c87ce328b7mr34743330b3a.42.1796142269941; 
 Tue, 01 Dec 2026 08:24:29 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8c87285b60csm20286009b3a.9.2026.12.01.08.24.29
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 08:24:29 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Tue, 01 Dec 2026 16:24:28 +0000
Subject: [PATCH] hw/sparc64/sun4u_iommu: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261201-sparc64-iommu-resettable-v1-1-acf87cf7eaeb@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMSw7CMAwA0atUXmOpCRBRroJYuIkDRvQjO0VIV
 e9OgOVbzKxgrMIG52YF5ZeYTGOF2zUQ7zTeGCVVg299cL51aDNpDAeUaRgWVDYuhfon4/HU5ZA
 o7XNHUPNZOcv7t75c/7alf3As3x9s2wfA1wXtfAAAAA==
X-Change-ID: 20261201-sparc64-iommu-resettable-589f6dad3f9a
To: qemu-devel@nongnu.org
Cc: Mark Cave-Ayland <mark.cave-ayland@ilande.co.uk>, 
 Artyom Tarasenko <atar4qemu@gmail.com>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::434;
 envelope-from=aleszlucero@gmail.com; helo=mail-pf1-x434.google.com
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
iommu_reset_hold().

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/sparc64/sun4u_iommu.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/sparc64/sun4u_iommu.c b/hw/sparc64/sun4u_iommu.c
index fe9d47b..93438a1 100644
--- a/hw/sparc64/sun4u_iommu.c
+++ b/hw/sparc64/sun4u_iommu.c
@@ -283,9 +283,9 @@ static const MemoryRegionOps iommu_mem_ops = {
     .endianness = DEVICE_BIG_ENDIAN,
 };
 
-static void iommu_reset(DeviceState *d)
+static void iommu_reset_hold(Object *obj, ResetType type)
 {
-    IOMMUState *s = SUN4U_IOMMU(d);
+    IOMMUState *s = SUN4U_IOMMU(obj);
 
     memset(s->regs, 0, IOMMU_NREGS * sizeof(uint64_t));
 }
@@ -309,8 +309,9 @@ static void iommu_realize(DeviceState *ds, Error **errp)
 static void iommu_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
-    device_class_set_legacy_reset(dc, iommu_reset);
+    rc->phases.hold = iommu_reset_hold;
     dc->realize = iommu_realize;
 }
 

---
base-commit: 9751c62358073580cbf330a4df22077a7c6a407c
change-id: 20261201-sparc64-iommu-resettable-589f6dad3f9a

Best regards,
--  
Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>


