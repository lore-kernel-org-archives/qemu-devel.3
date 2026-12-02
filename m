Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17212606A322
	for <qemu-devel@archiver.kernel.org>; Wed,  2 Dec 2026 20:07:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AZVTwqTl
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYqbG-0007vn-26; Wed, 02 Dec 2026 15:06:46 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYqbE-0007vF-GX
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 15:06:44 -0500
Received: from mail-pl1-x636.google.com ([2607:f8b0:4864:20::636])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYqbC-0000yK-Si
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 15:06:44 -0500
Received: by mail-pl1-x636.google.com with SMTP id
 d9443c01a7336-2f04bea9a93so118550505ad.3
 for <qemu-devel@nongnu.org>; Wed, 02 Dec 2026 12:06:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796242001; x=1796846801; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=iOgUhWXzgoH3ggDTR7eWQ5CYbV1Sp1xUmfFM+BQpFOo=;
 b=AZVTwqTliAW0nRysl5UhGh2lTCVQ6gTDu+h7o9CpNj98vZyQcGjjbDH47LlSFiAmV6
 SD40u05vQlB2mF8xDnAGh7UgU1fdnho0UVsBZWEb6e01cr9f5G8my3qC/GVYvKDhyi29
 sR+ERuIjaviMlWaO1AGcyiSZrVVIQi/WVosubGKt7e6F/yVtmwjvGTSNeo09OIa566AF
 k9HtlYcPyeMKl7EXYB70ITBYPp1G+FhLFCBOFawbMYVf/D2N6c/WUzzvgUiYu6mCL34t
 e/vjOVOiR4ccGhIh9NQ9s2dkRvehfbqOQgFDGWUxQNxaSK5wv986daL0nvutFWFpAbvk
 zvtA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796242001; x=1796846801;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=iOgUhWXzgoH3ggDTR7eWQ5CYbV1Sp1xUmfFM+BQpFOo=;
 b=fO2c+4opgNtNaCmdZGLHSiE/cOB1/yxIbo4dsV81P0Y5nfiVVRpGwqnH4BPMnsFpGs
 amMGRqcRtlXt+Nbb0EWXFqEWnJ6yS+OZnGf+RTmAeIZXVmEmWlFjUsoMO8Hqw7y5SAHX
 jeu8Pk+zmESX+TRATJsdjDc5+K9aWs3zv6l7MrAhdobGl/F1dHfIjSe29oczZT+GDc9p
 OB1kHm9QyvEyVFMGTfkKB5g27ExbHH6T6TPm679REHyrlxWbzvkZ/EXx3ZB8dolZ8aS5
 yERYB1tlcV9A0pf/oOWU6G+YZQaM+BrLEtftm87UB5sNQo9Jqer+SsBiw0ZnQudklYCm
 fBlg==
X-Gm-Message-State: APuU4Z8FL9nUK9kfBhRqD6AFX/zJYNSng+JrfldTFBGMt8wORll28MuV
 fDwYXNLZXzWgdoblafmgCQfFi+dRH/Ez/DxGwBMrv60l9HBH02YvcXBr3rWHTYrJ
X-Gm-Gg: AZFdTZckdFhwrDWn5floF2WX7xTRcCz6NiSxqROOveK+TrxnktQ2alVSuN6cRq5oPbn
 znJvcKY46lUTZheCjk60xNzqtq9wwW5oFc9NphTsM8Tz7A+9CI4RuN/HaeyqmPzMiHQM2OtOEBE
 LKrSW2VCYr3vL2fvc65Nr531B1flxeYdNlVfHsSStcLASkF0AaMl6RlDbvVwuug2J4feDRQBLiU
 GMfpE2N+QwBfMecmitP1yY3kYaKQ8rTG1c5GmjBsOYQ49kEvs2y+cDWecQ/+WTArFgq6ieRSRVV
 fo2Armw/vkSw040uykK+Ssa3fn7lhh0h3U0EmDybt3/4sCHDuWjN3eLsdlDiaKE39eglG3E3ZgF
 1pwI/6rG8BmgWVPHi0a9sPgT4+QfiqiX9gxY5+ORk9ON+ikHPfDaABU06K5iU3ChEvNmJNSVlnK
 ri15jRyVY09PBvzcZFLdmN0j3ZEpzEam+bc/VtTfVRpPlPVadfASr8siTDkVWzpvLytlWYQKIXB
 81MN6S1xF3NnNsGPXuDfeF14iaGcCcqGv2Af6nKCis/Zo9fzzV/9P2hrAVG8ikjpTanO5+022yH
 cycI+Wl3GlU8ztHxERF+DXlYlIlYHLUXM51ZFh9/cYWsQBKLKo1qQdk00ut/eO9gGUGMuK+wssV
 kuy8Ryws0vIf0F27vg5pdLUQ84kEUYsy2jlncVjqVZZAj22f4Lld5
X-Received: by 2002:a17:902:e802:b0:2ef:dbee:373e with SMTP id
 d9443c01a7336-2f03efb10a4mr494405455ad.6.1796242001385; 
 Wed, 02 Dec 2026 12:06:41 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f15f6c27cfsm38365485ad.35.2026.12.02.12.06.40
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 12:06:40 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Wed, 02 Dec 2026 20:06:38 +0000
Subject: [PATCH 4/5] hw/net/can/ctucan_pci: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261202-can-resettable-v1-4-dbfd4515c57f@gmail.com>
References: <20261202-can-resettable-v1-0-dbfd4515c57f@gmail.com>
In-Reply-To: <20261202-can-resettable-v1-0-dbfd4515c57f@gmail.com>
To: qemu-devel@nongnu.org
Cc: Pavel Pisa <pisa@cmp.felk.cvut.cz>, 
 Francisco Iglesias <francisco.iglesias@amd.com>, 
 Vikram Garhwal <vgarhw@gmail.com>, Jason Wang <jasowangio@gmail.com>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::636;
 envelope-from=aleszlucero@gmail.com; helo=mail-pl1-x636.google.com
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
ctucan_pci_reset_hold().

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/net/can/ctucan_pci.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/net/can/ctucan_pci.c b/hw/net/can/ctucan_pci.c
index 4065477..0363827 100644
--- a/hw/net/can/ctucan_pci.c
+++ b/hw/net/can/ctucan_pci.c
@@ -77,9 +77,9 @@ struct CtuCanPCIState {
     CanBusState     *canbus[CTUCAN_PCI_CORE_COUNT];
 };
 
-static void ctucan_pci_reset(DeviceState *dev)
+static void ctucan_pci_reset_hold(Object *obj, ResetType type)
 {
-    CtuCanPCIState *d = CTUCAN_PCI_DEV(dev);
+    CtuCanPCIState *d = CTUCAN_PCI_DEV(obj);
     int i;
 
     for (i = 0 ; i < CTUCAN_PCI_CORE_COUNT; i++) {
@@ -240,6 +240,7 @@ static void ctucan_pci_instance_init(Object *obj)
 static void ctucan_pci_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
     PCIDeviceClass *k = PCI_DEVICE_CLASS(klass);
 
     k->realize = ctucan_pci_realize;
@@ -253,7 +254,7 @@ static void ctucan_pci_class_init(ObjectClass *klass, const void *data)
     dc->desc = "CTU CAN PCI";
     dc->vmsd = &vmstate_ctucan_pci;
     set_bit(DEVICE_CATEGORY_MISC, dc->categories);
-    device_class_set_legacy_reset(dc, ctucan_pci_reset);
+    rc->phases.hold = ctucan_pci_reset_hold;
 }
 
 static const TypeInfo ctucan_pci_info = {

-- 
2.53.0


