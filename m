Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E989606A322
	for <qemu-devel@archiver.kernel.org>; Wed,  2 Dec 2026 20:07:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=D5Vx5ps5
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYqbE-0007ua-AW; Wed, 02 Dec 2026 15:06:44 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYqbB-0007tU-Va
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 15:06:42 -0500
Received: from mail-pl1-x62d.google.com ([2607:f8b0:4864:20::62d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYqbA-0000xo-FB
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 15:06:41 -0500
Received: by mail-pl1-x62d.google.com with SMTP id
 d9443c01a7336-2f05b465cd1so35980755ad.3
 for <qemu-devel@nongnu.org>; Wed, 02 Dec 2026 12:06:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796241999; x=1796846799; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=15kLyIZd6Fk+yeDJj6Cz41owZtNgvXHroA5h47jx3Dg=;
 b=D5Vx5ps56p1M5enSw6U61yJ6BkOTKWKqDzpPLaQwa5pBDSrQTGTsdN5nOTAilbVFxj
 1It1WX4A3BF5TDGNzYSK13NWa4HmBk1mvWRnZpRUCAwtMbxBq3/bS99/Sn5QVvT/Ox3A
 EhSA0C6DIRK4SAmm61Mx7gybNcVaXB4BpUhB9N1ue6VZCbhB44sf1R1fWuLOq1GoTBqE
 dFGn+dHuAkK2Xs0xk/KVfzuFxJ7nUtjOhcDrtZv+DvZmHVxRNWdWlhHpt1mDCemAzxS5
 bjEHNyI3HEVbdJEW439M0dQB2rlDAR1u23EUswp9zm29a2A6tGmBnsGd3rarWU8liDY8
 8JhQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796241999; x=1796846799;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=15kLyIZd6Fk+yeDJj6Cz41owZtNgvXHroA5h47jx3Dg=;
 b=U7X3FyJJPrCDwlKY4ewrq8MOkqVx0Y+EG15RZPrt4fhnMHXumwlURApdCS3xWDaLlr
 +J0mON2RCTX/+jhxYxCds7QO0yZysTPoPDyO7kcZLAFbm/sPMeECbbJQdcZon4GOKqy5
 W5DaRtcu628dk80KOS83Zxxx93LnT0Nt/SeUzB40sucPO83PtOuESCI5wS0OXBpoYGH/
 EAWEDlSXEJhg6Py+eoYT8GFgvF73IFJ3AIL0iUf5DARKgxUEG6mpwkUexZlI6DUckeUH
 3num4Tud7UxXBPP06ohjy9x94d7wz82+JwWkFmq+/ewjbDX6zVc2RIu3jOFcoIHPWgQ9
 zEWQ==
X-Gm-Message-State: APuU4Z+72avj+G+Zwx4PPI5XK+SrS9WG6wORwPlLazdDj3eckuhng6GM
 OSm9TQwlRLMfOXI98+M8SgQO0e+AErliexFmcEvwLzksIltcVJ3QgkvN+7De+iWM
X-Gm-Gg: AZFdTZfWPM1qK8+2QDCBYwhH+IRyrHV5g26qbcqkvy/vubNIgowrAnB8J5TBhKELn6x
 rRYgUrj4rwR+UZRA+YT5pyDtdi1wL+Vno9OEL3B+3s4kkmCE7KYbO48ylVQadlPgreE2VRJBqYS
 PMHedrQqd9Hr9tjVPTZq6dTPpzMG8NSrGe+t1w8WwNmLm1Z0+lMUZ7DtVBVHpkIBqSVpr8I1Huf
 n0FBsCbKg6rq2/0jQkc63GNdCXtiV/DxWAeDhjQCcyIHKrvga+N7yGHsGH8k4R0u/icIp1JOOTw
 V2q1F5e7WL3I07ZmA1KGKYYcQzgrMy3b0lQvB3fhc3j5GgdBmy3lDKToh0F8S+4kub4XKW7Ee6B
 CWKioutQw0tcF7VNOmgRORQRN8h3F+buL33e36P3pzdUwsKEIoebWKPStJO0h8WCcepl6OKhuRH
 +Hc/bGENiwSPbBdbC6YCKCJXyKiZc386W7rVtVNY3aTHYLOFhjmXvHmRBeeRC+Dzj+FRBIu+Ydz
 8qsqD/nOZVdWhGC8J1CsjXtdjGYYk/dFjxBhm/LhNv3wdtF6Xk7uz66UG2NQigtL0uX2Pcdxufz
 j6YzayaI9Trcq8yL1sCcbJ5vIgsiv5KX+AUKH+MeqAPie2BFHtBmwb1PvYV/uuZwQ+Vm/eeMEY+
 q2uvtAvg2KkbxQ3mJQfDap61yQSlM9Ss=
X-Received: by 2002:a17:902:f70b:b0:2f0:21d5:7cc0 with SMTP id
 d9443c01a7336-2f03f16a179mr419993215ad.41.1796241998616; 
 Wed, 02 Dec 2026 12:06:38 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f15f6c27cfsm38365485ad.35.2026.12.02.12.06.37
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 12:06:37 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Wed, 02 Dec 2026 20:06:35 +0000
Subject: [PATCH 1/5] hw/net/can/can_kvaser_pci: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261202-can-resettable-v1-1-dbfd4515c57f@gmail.com>
References: <20261202-can-resettable-v1-0-dbfd4515c57f@gmail.com>
In-Reply-To: <20261202-can-resettable-v1-0-dbfd4515c57f@gmail.com>
To: qemu-devel@nongnu.org
Cc: Pavel Pisa <pisa@cmp.felk.cvut.cz>, 
 Francisco Iglesias <francisco.iglesias@amd.com>, 
 Vikram Garhwal <vgarhw@gmail.com>, Jason Wang <jasowangio@gmail.com>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::62d;
 envelope-from=aleszlucero@gmail.com; helo=mail-pl1-x62d.google.com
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
kvaser_pci_reset_hold().

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/net/can/can_kvaser_pci.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/net/can/can_kvaser_pci.c b/hw/net/can/can_kvaser_pci.c
index f2912b2..c7ffbdc 100644
--- a/hw/net/can/can_kvaser_pci.c
+++ b/hw/net/can/can_kvaser_pci.c
@@ -103,9 +103,9 @@ static void kvaser_pci_irq_handler(void *opaque, int irq_num, int level)
     }
 }
 
-static void kvaser_pci_reset(DeviceState *dev)
+static void kvaser_pci_reset_hold(Object *obj, ResetType type)
 {
-    KvaserPCIState *d = KVASER_PCI_DEV(dev);
+    KvaserPCIState *d = KVASER_PCI_DEV(obj);
     CanSJA1000State *s = &d->sja_state;
 
     can_sja_hardware_reset(s);
@@ -285,6 +285,7 @@ static void kvaser_pci_instance_init(Object *obj)
 static void kvaser_pci_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
     PCIDeviceClass *k = PCI_DEVICE_CLASS(klass);
 
     k->realize = kvaser_pci_realize;
@@ -295,7 +296,7 @@ static void kvaser_pci_class_init(ObjectClass *klass, const void *data)
     k->class_id = 0x00ff00;
     dc->desc = "Kvaser PCICANx";
     dc->vmsd = &vmstate_kvaser_pci;
-    device_class_set_legacy_reset(dc, kvaser_pci_reset);
+    rc->phases.hold = kvaser_pci_reset_hold;
     set_bit(DEVICE_CATEGORY_MISC, dc->categories);
 }
 

-- 
2.53.0


