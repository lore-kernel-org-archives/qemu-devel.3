Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70A8E606A681
	for <qemu-devel@archiver.kernel.org>; Wed,  2 Dec 2026 20:07:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zCq59J+r
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYqbF-0007vi-Rg; Wed, 02 Dec 2026 15:06:45 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYqbD-0007uN-DW
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 15:06:43 -0500
Received: from mail-pl1-x62c.google.com ([2607:f8b0:4864:20::62c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYqbB-0000y4-Rn
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 15:06:43 -0500
Received: by mail-pl1-x62c.google.com with SMTP id
 d9443c01a7336-2f0426a65e0so76410795ad.3
 for <qemu-devel@nongnu.org>; Wed, 02 Dec 2026 12:06:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796242000; x=1796846800; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=xoNtqCjN3Fp/76tM/JIgI6QbIHxJ9KQ3FR6J1ASs4lM=;
 b=zCq59J+r6cCBS0XTa3zOmPKuJ+z/e+P8XSBC+kWgv/Ur9A+HwAeZmvHVjQ3076+Y8N
 4miiKsmGrHIpJtzoIqt+ewsrkDvmEE2uXMuqtU5CZFhWEoLEc66JbYulUUemNs1bVBvr
 MSkbxxhOqoytnTPItQj4TPyq40feALZfTZFU1CEM1TUFVMCi7vyLDBUSeRVg26CPYM5j
 oNDTx2KvPZ8kOEB2xF6KhAa5Z31FTp/NoldQHgYvfMK3NaJcfk4tlTdnxhDSP7CWyS5/
 k6H8ghJOzTPMiEHy6c4yZSixlE0D6FFFpwy8BJBoeBflaJoUDH5VWJxV3Edl5H712w/h
 OgMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796242000; x=1796846800;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=xoNtqCjN3Fp/76tM/JIgI6QbIHxJ9KQ3FR6J1ASs4lM=;
 b=0rq7h0EDbIXOY9PKsGiojh05hGCcB0VK4LaW2rdgfZc3IDjlyK0hPWQMFSL875+Jdj
 wzrtbhOO6RCN+xFuVrY6wrB8e2Tofo6YeTZs6a2Kak7G+0JIgBD89Pp61t6cpZHJpW4m
 rDDJAva9hSoijnazmtJysoAB7RphORKlbVdbaRDv8Uto7fhoK+peUhwITmMKGO4Fso7S
 qY9Cy2h0UcjQH0nmWgg7LfH1T37lsZa9rsqgnnOW8CAWmeRdomUY29nrNw81DuG7YI4D
 aAkRdOp6ZnNe6I4n2FQw4rxnvWiVZG/kDouhWsxtWL1FtACtLczxEw1sV7jiv4EUMVQQ
 cFpA==
X-Gm-Message-State: APuU4Z/MnDjklYqao0kvq+ipN3bpz+3jHkOv/z3xjTIJB3jYaYwhPp4L
 6SZDdtnbqsZvxhac/KKcLkxGsrL9HTQSVLYsyxzHrPyL6e9yLEQWifrknk8Wg4Ba
X-Gm-Gg: AZFdTZe3cQPRP5ddLJpMR6twPWFOckuaGvd2M7bDQR/b5lIyeo/NiKq2xWzvPOGBRQx
 yA08v9fZdE+rIQlJ6we2v4uuoBJbCRrZ2ATsaavfGwkqzkpThfZB0PF+aU05wpi2f/Wuej03Ow3
 tHLcOTX8GsXk8MdTtMxrrszxEBmNmCYC1lTRbUaVQ7ORIHgc9ZF4UAUZRTLE+1IPiPs2oc3jR7U
 yllG0cakyIJLo6DfbZpJNebkz++tyP4sWPzFzdUHE+oyzdtYZ3sehCeCFA4F0Mc2guCOJW4UtvH
 b6ymlERu08FQLQJ8bgMT9mfGa/mTR1/qHpri9+UaG7Xsb2NSRQs64wYe3cPTFFg3C8qCC68x1hc
 +mfx3+Khj0Nx0iz+t3hFYxcrcJGDPlWMtxT+kl1d3Rv7Bi2RyvIHM38eXWPlTPH9aUsZ3x3Gf21
 Paz0eAVsJupPHClJTSRd16uPcIJbMH7F9fhvlLipaa3fLStg5FGC2q0vlaTLpvtLT6MHCwYTZI3
 ZUCZ5uIrlwUBGoMPzupSYu1hyLdxx28yC2gz8sFxynrs1rT9L6B8234Ni4ciAjruinbUaAd8lBM
 dmKSzPMjchPoOq+POHB0mCZGNROP8dnDMpB17zmXumNSTFB/BPt8bPIa4uUGtQqli9/A9yWTWrI
 FzScIbuz5oDSbEK4Xn+X6Nd1CpKAgnmc=
X-Received: by 2002:a17:903:298c:b0:2ed:42d5:e682 with SMTP id
 d9443c01a7336-2f03f21d8f7mr399780215ad.41.1796242000275; 
 Wed, 02 Dec 2026 12:06:40 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f15f6c27cfsm38365485ad.35.2026.12.02.12.06.39
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 12:06:39 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Wed, 02 Dec 2026 20:06:37 +0000
Subject: [PATCH 3/5] hw/net/can/can_pcm3680_pci: Convert to Resettable
 interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261202-can-resettable-v1-3-dbfd4515c57f@gmail.com>
References: <20261202-can-resettable-v1-0-dbfd4515c57f@gmail.com>
In-Reply-To: <20261202-can-resettable-v1-0-dbfd4515c57f@gmail.com>
To: qemu-devel@nongnu.org
Cc: Pavel Pisa <pisa@cmp.felk.cvut.cz>, 
 Francisco Iglesias <francisco.iglesias@amd.com>, 
 Vikram Garhwal <vgarhw@gmail.com>, Jason Wang <jasowangio@gmail.com>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::62c;
 envelope-from=aleszlucero@gmail.com; helo=mail-pl1-x62c.google.com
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
pcm3680i_pci_reset_hold().

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/net/can/can_pcm3680_pci.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/net/can/can_pcm3680_pci.c b/hw/net/can/can_pcm3680_pci.c
index ea45de2..6063c17 100644
--- a/hw/net/can/can_pcm3680_pci.c
+++ b/hw/net/can/can_pcm3680_pci.c
@@ -70,9 +70,9 @@ struct Pcm3680iPCIState {
     CanBusState     *canbus[PCM3680i_PCI_SJA_COUNT];
 };
 
-static void pcm3680i_pci_reset(DeviceState *dev)
+static void pcm3680i_pci_reset_hold(Object *obj, ResetType type)
 {
-    Pcm3680iPCIState *d = PCM3680i_PCI_DEV(dev);
+    Pcm3680iPCIState *d = PCM3680i_PCI_DEV(obj);
     int i;
 
     for (i = 0; i < PCM3680i_PCI_SJA_COUNT; i++) {
@@ -227,6 +227,7 @@ static void pcm3680i_pci_instance_init(Object *obj)
 static void pcm3680i_pci_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
     PCIDeviceClass *k = PCI_DEVICE_CLASS(klass);
 
     k->realize = pcm3680i_pci_realize;
@@ -240,7 +241,7 @@ static void pcm3680i_pci_class_init(ObjectClass *klass, const void *data)
     dc->desc = "Pcm3680i PCICANx";
     dc->vmsd = &vmstate_pcm3680i_pci;
     set_bit(DEVICE_CATEGORY_MISC, dc->categories);
-    device_class_set_legacy_reset(dc, pcm3680i_pci_reset);
+    rc->phases.hold = pcm3680i_pci_reset_hold;
 }
 
 static const TypeInfo pcm3680i_pci_info = {

-- 
2.53.0


