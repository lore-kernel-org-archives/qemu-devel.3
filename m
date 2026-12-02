Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 120A0606A31A
	for <qemu-devel@archiver.kernel.org>; Wed,  2 Dec 2026 11:10:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SytCdMYC
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYiDe-00063U-Qz; Wed, 02 Dec 2026 06:09:51 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYiDd-000636-1g
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 06:09:49 -0500
Received: from mail-pg1-x532.google.com ([2607:f8b0:4864:20::532])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYiDb-0008VA-Bl
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 06:09:48 -0500
Received: by mail-pg1-x532.google.com with SMTP id
 41be03b00d2f7-cddc250d815so5055382a12.2
 for <qemu-devel@nongnu.org>; Wed, 02 Dec 2026 03:09:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796209786; x=1796814586; darn=nongnu.org;
 h=cc:to:message-id:content-transfer-encoding:content-type
 :mime-version:subject:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=OQ2i7bCBcjftU3NouXp94VMFA9YtnR1D/44MZ1FLd7w=;
 b=SytCdMYCTgK5HzM3sogeCyEfLVAexBVdjO2HcpD+o3IyaDJDLWJRv/vflKMdXJ0deK
 EjU00ttxvzH+DL34W6tqo1XfKVTm/ScxiFKB3YnY1S2AKHQ6Ep3JaPtmtyntl8BFRXIG
 r1HQE8BS3HJgl2b4v+W8Pa5VlcgHvJ2AzZX5RfwQRhQFlJ2nMyGjpP37htF3sNNwomKe
 f29LVG4UHf1t9iYXLclRXen1N9Yqcs1VPrKJnJm05cn9+XZNlR9khuDLjYhc65F/hJod
 LrDKn5GmgkwkfmgdBx2lxQE4TrfX5SmAvw0K+zDYxamp7GEkPvZ5NZRzYsKSfJ9vGRwZ
 uUng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796209786; x=1796814586;
 h=cc:to:message-id:content-transfer-encoding:content-type
 :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=OQ2i7bCBcjftU3NouXp94VMFA9YtnR1D/44MZ1FLd7w=;
 b=JgleEci4LdWbGRCjisSbNCM4NEiggQ1xqJdiGFOST+mriJKai153MQNW3l65jiIn9V
 6Bpv96oBJqLYTwXjBV7QXtX5E9TaMv0Zzc6Q9cPZVQ/fBLucDhdwNX7Vfz79NGOPzsyO
 m9KWObwGFqcnlejz2RSt9geg9mTeOwn4yW9c4vZA37V4xrt55LdYAE0o+i2cm3tNWo51
 79ecRuT/oWnp6a1zimR7uv1vSvhNw+pi228Oa7bWw85MpGJl0u4pEjtHs9F4XzcM7nfk
 i+STB9kb7AE+fvcAF0Bf3pX16sMJyeSv69LHeDAWh+k3x8lFOXhU16Gs3MVpHXSQKO6q
 +6QQ==
X-Gm-Message-State: APuU4Z89HmPbR3ueSdIjk48t2jjXMmJS/UdK3xRGo12xuB3WuRFSsvjE
 07ziorDFx2D9r0gshB/X8651o6sqpkRi8O7mzoYjdUrfvbuDxwYbg4dJ
X-Gm-Gg: AZFdTZeNsBY9/5zq57chwwil5NNDeXUmz5XOmAYvYtp1RWgh8w7mZ2Q0g5n4Sp+Ho58
 z5tJIx+EEicq8Lqn+UJehrG0ejLQosdtIXa1KZSDdo5F9cxxcL5olbe9ifyb4Vs8dxwzURtLu2h
 osePj+3u6w308bl3kldUXlzAXBNm71FGLv+ixR1fL3yGBH/LpQ9QsFcA9gqI57AYLaTSSKfu/Ic
 e9bcvbZrRYl6Jwdg9Qxt6lJqfwMzlFb5B2raeMIAHynpmROCxACL1XnsB9d3EIkNCVSeaZH83VZ
 uR/HKqz9b+MA666ldQl+/1xufIIQJqYvW0BCHXncETRHMVjak2TXtHdUL4Ol+14m/IGHEzSqKFI
 BE+KsNlEgA1KkAqUA36P3fWtDUox0iD+m/JkehZQRl/wTEMNbQas6auVJ5tWUbFQ0DFxySA3GCz
 7SN46PDUU1HeafEWnfGef+L06UI6si1JspRWEGkf1WKaFdomBLei5cmbjqYIWX2VX6fLEFPn91h
 0n20xCU29Muq4ZCgUesDN0m0DZdH0lvYauqBiMrZuT6IRFz9A8B63pl2rdelW6ro1AYOJqkog5w
 tSU3fAtuIV6FhjKBEpi1jl3KvhCON3w1VbaqUtqmHW8Mc91Vw7/3S25lShsUFJxWkIqaeBhvU5K
 WvoWEc+lBXNtrowHRxg9M76gmXWRlMWK9
X-Received: by 2002:a05:6a20:734b:b0:3eb:80ad:687e with SMTP id
 adf61e73a8af0-4014a47032amr44811223637.10.1796209785734; 
 Wed, 02 Dec 2026 03:09:45 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 41be03b00d2f7-cde6d028a54sm20302206a12.18.2026.12.02.03.09.45
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 03:09:45 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Wed, 02 Dec 2026 11:09:44 +0000
Subject: [PATCH] hw/ppc/spapr_cpu_core: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261202-ppc-spapr-cpu-core-resettable-v1-1-47568cd0c9be@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQrCMBBG4auUWTvQBCnEq4iLdPqrEWmHmVSE0
 rsbdfPg27yNHFbgdOo2MryKl2VuCIeO5J7nG7hMzRT7OIQWVhV2zWosurIsBjY4as3jExySTH2
 MQzrmRO2hhmt5//7ny9++jg9I/U5p3z/hKJ+KgQAAAA==
X-Change-ID: 20261202-ppc-spapr-cpu-core-resettable-19cd022694a9
To: qemu-devel@nongnu.org
Cc: Nicholas Piggin <npiggin@gmail.com>, 
 Harsh Prateek Bora <harshpb@linux.ibm.com>, 
 Amit Machhiwal <amachhiw@linux.ibm.com>, qemu-ppc@nongnu.org, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::532;
 envelope-from=aleszlucero@gmail.com; helo=mail-pg1-x532.google.com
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

Replace the deprecated device_class_set_legacy_reset() with the Resettable interface by implementing the hold phase in spapr_cpu_core_reset_hold().

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/ppc/spapr_cpu_core.c | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/hw/ppc/spapr_cpu_core.c b/hw/ppc/spapr_cpu_core.c
index 9a93519..551b91c 100644
--- a/hw/ppc/spapr_cpu_core.c
+++ b/hw/ppc/spapr_cpu_core.c
@@ -212,10 +212,10 @@ static void spapr_unrealize_vcpu(PowerPCCPU *cpu, SpaprCpuCore *sc)
 /*
  * Called when CPUs are hot-plugged.
  */
-static void spapr_cpu_core_reset(DeviceState *dev)
+static void spapr_cpu_core_reset_hold(Object *obj, ResetType type)
 {
-    CPUCore *cc = CPU_CORE(dev);
-    SpaprCpuCore *sc = SPAPR_CPU_CORE(dev);
+    CPUCore *cc = CPU_CORE(obj);
+    SpaprCpuCore *sc = SPAPR_CPU_CORE(obj);
     int i;
 
     for (i = 0; i < cc->nr_threads; i++) {
@@ -228,7 +228,7 @@ static void spapr_cpu_core_reset(DeviceState *dev)
  */
 static void spapr_cpu_core_reset_handler(void *opaque)
 {
-    spapr_cpu_core_reset(opaque);
+    device_cold_reset(DEVICE(opaque));
 }
 
 static void spapr_delete_vcpu(PowerPCCPU *cpu)
@@ -376,11 +376,12 @@ static const Property spapr_cpu_core_properties[] = {
 static void spapr_cpu_core_class_init(ObjectClass *oc, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(oc);
+    ResettableClass *rc = RESETTABLE_CLASS(oc);
     SpaprCpuCoreClass *scc = SPAPR_CPU_CORE_CLASS(oc);
 
     dc->realize = spapr_cpu_core_realize;
     dc->unrealize = spapr_cpu_core_unrealize;
-    device_class_set_legacy_reset(dc, spapr_cpu_core_reset);
+    rc->phases.hold = spapr_cpu_core_reset_hold;
     device_class_set_props(dc, spapr_cpu_core_properties);
     scc->cpu_type = data;
 }

---
base-commit: 9751c62358073580cbf330a4df22077a7c6a407c
change-id: 20261202-ppc-spapr-cpu-core-resettable-19cd022694a9

Best regards,
--  
Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>


