Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27AFB606A31A
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 16:07:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wm30wAx5
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYQNc-00024P-EQ; Tue, 01 Dec 2026 11:07:02 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYQNP-0001wd-GQ
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 11:06:43 -0500
Received: from mail-pj1-x102f.google.com ([2607:f8b0:4864:20::102f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYQNN-0005or-Fs
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 11:06:42 -0500
Received: by mail-pj1-x102f.google.com with SMTP id
 98e67ed59e1d1-3ac78f4c10bso5241034a91.1
 for <qemu-devel@nongnu.org>; Tue, 01 Dec 2026 08:06:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796141200; x=1796746000; darn=nongnu.org;
 h=cc:to:message-id:content-transfer-encoding:content-type
 :mime-version:subject:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=d/x0CTjMe3FVkjnLWAEjvtduQB4cC8gbTkJB+hKh+cQ=;
 b=wm30wAx5TA42BqkJIgwBOpd7/8qgsxSTFKWXHNGCJwIh0FZ1haiVlmn3q9H/QJd0Jo
 kc7HwszepeU61cfwKuyB7DTG0bj792EfWMtT1tSX+e80Vh4ByfpQ7XiNco1vwCt73yRe
 7mwKk2R9RuwaCMrDEExtQX9rpEO4QlV6tbzPKmOIXx7a0pCmPh/zwy3SS4shUjKpo7bw
 RqrUDdLZ5EwZe+nRpZwAb39SiAOPSdog2+BkgEYQ0/z8i/JvYvspP5p4ylBuzHUcI693
 ht3Bd1KTmA/PXLmg7z149B/HVuqEqy5PBYkE3GS5FLfBZK8eWr0rF2jPQYlw0KVYsvBk
 38kQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796141200; x=1796746000;
 h=cc:to:message-id:content-transfer-encoding:content-type
 :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=d/x0CTjMe3FVkjnLWAEjvtduQB4cC8gbTkJB+hKh+cQ=;
 b=uCLiYO0yP36kGO4Y+muWLvYpaohxgILZhbCd7vbeBd8l0puBj4ucg+1RgHIPzNqMUl
 sJKhNj9VBd7sRggKqzloDYPfTZpn4rjPqr+tbKQsLcZQW9uxk0yT/pDFmrOEd4rkNPbE
 WbbdTdzxTcsueoIwpBSmztP1EhkvOR0etD3LxpCGVgKuXHIwYrIxkLq1KaTCR+oEAjA9
 F7Jlw/ZWo5ad7Go3UwSdKd8ddJEAA1cJM1JfNFrt4B7wYxq8FEN7DQwSsX4FSDFcPIsM
 j/gTR3Ggx0gFZwVrhw0iMJGyvmK3qSvSLvBbQqxUKCX4Kr4ljTmrLY7t86HdjqBmDkNu
 MMIA==
X-Gm-Message-State: APuU4Z81FCZeXaOz/H+5ff7e7YYJo3oNhGVbLih7E3m3mWcXBa6KBxLs
 NvtCMA9nVFZawYOmup8pC9UG2sREG8D0J5b6bCdQFMsZSEkeCS19txsU
X-Gm-Gg: AZFdTZeNRLQRifA27e/Jb/oCFGGM2URiTlBJ+DLF6nSupLpl3sXkggEKBCZJ6Xu1Vsy
 yb6c71xbNetNF9lCGIRS9I5cSzW3ei3QMkXb3L9hSHwI7ugml1Y4V4213ACQ+j56BMS+cICZQ+r
 Fh5fSP2OcXd4aaYINgUwvQaCf9xMVLwhTqFwq1afNiut42W/TDx9xgRKduirSzZJp+vFqRVRhHi
 mXMs08aRhyF0pbLSNYAeA4pfv/Ly+UCRWYKfCHkctPskMZaYDHkTzrQH+ASWHTHiocpSwBYJsm0
 yfshXyLheZrrkUmTazIzdjSSl/MzG4LkjPjlePqZUkRIWO6CrltL1CHtjlEyjgbZPJdhj6PB/Fm
 h8SPt4XFrAyiDvnBNJGwgK2QAyzzVePoi6t+CmW72TEEnMp9D9fSCnOLCnUyk3np8oEPTuX85U4
 Yc0+JHvd7WLdzuyBgC4L11V1/as8pH5G9QbioOuJQdNBE5Z+ItPsHKcqh579jmsk0qdjcSAv1Fh
 beO9398+asUGX2Xmls6t17UPRQfKYGfG70sSmd3NR+W6n90mZZu1lTYUCS6ie1ClGC4physJpky
 bzNL3jaFy/C91s3GqYkErgnkZ1wtApkC5C5D888gMfZIyq7z64p7VruqLt9Nv/MBIHXm8b4K1Km
 /sUgcYcXzvn5J/CTeeQK+gNEz5bJqW40=
X-Received: by 2002:a17:90b:3d92:b0:3b0:91ce:672e with SMTP id
 98e67ed59e1d1-3b41c8dc8a3mr34393401a91.17.1796141199605; 
 Tue, 01 Dec 2026 08:06:39 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 41be03b00d2f7-cde6cfcadffsm20237299a12.9.2026.12.01.08.06.38
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 08:06:39 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Tue, 01 Dec 2026 16:06:38 +0000
Subject: [PATCH] hw/tricore/tricore_testdevice: Drop empty legacy reset handler
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261201-tricore-resettable-v1-1-784df2009941@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQ6CMBBG4auQWdukHQGJVzEsoPzAGANmphoTw
 t2puvwW721kUIHRtdhI8RaTdckIp4Li3C0TnAzZxJ7rwD64pBJXhVMYUur6BxxXgRvflJdzWVE
 On4pRPr/prf3bXv0dMX1PtO8HJ30SnHYAAAA=
X-Change-ID: 20261201-tricore-resettable-251280847345
To: qemu-devel@nongnu.org
Cc: qemu-trivial@nongnu.org, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::102f;
 envelope-from=aleszlucero@gmail.com; helo=mail-pj1-x102f.google.com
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

tricore_testdevice_reset() is an empty no-op and TYPE_TRICORE_TESTDEVICE
inherits directly from TYPE_SYS_BUS_DEVICE which does not implement a
reset method. Remove the empty callback, its legacy reset registration,
and the now-empty class_init function.

Cc: qemu-trivial@nongnu.org
Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/tricore/tricore_testdevice.c | 12 ------------
 1 file changed, 12 deletions(-)

diff --git a/hw/tricore/tricore_testdevice.c b/hw/tricore/tricore_testdevice.c
index 2eb1673..b543c43 100644
--- a/hw/tricore/tricore_testdevice.c
+++ b/hw/tricore/tricore_testdevice.c
@@ -36,10 +36,6 @@ static uint64_t tricore_testdevice_read(void *opaque, hwaddr offset,
     return 0xdeadbeef;
 }
 
-static void tricore_testdevice_reset(DeviceState *dev)
-{
-}
-
 static const MemoryRegionOps tricore_testdevice_ops = {
     .read = tricore_testdevice_read,
     .write = tricore_testdevice_write,
@@ -58,19 +54,11 @@ static void tricore_testdevice_init(Object *obj)
                           "tricore_testdevice", 0x4);
 }
 
-static void tricore_testdevice_class_init(ObjectClass *klass, const void *data)
-{
-    DeviceClass *dc = DEVICE_CLASS(klass);
-
-    device_class_set_legacy_reset(dc, tricore_testdevice_reset);
-}
-
 static const TypeInfo tricore_testdevice_info = {
     .name          = TYPE_TRICORE_TESTDEVICE,
     .parent        = TYPE_SYS_BUS_DEVICE,
     .instance_size = sizeof(TriCoreTestDeviceState),
     .instance_init = tricore_testdevice_init,
-    .class_init    = tricore_testdevice_class_init,
 };
 
 static void tricore_testdevice_register_types(void)

---
base-commit: 9751c62358073580cbf330a4df22077a7c6a407c
change-id: 20261201-tricore-resettable-251280847345

Best regards,
--  
Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>


