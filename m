Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87258606A31D
	for <qemu-devel@archiver.kernel.org>; Thu, 17 Dec 2026 03:22:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NLav5ARe
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xe24i-0007Hf-Uy; Wed, 16 Dec 2026 22:22:37 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alistair23@gmail.com>)
 id 1xe24g-0007HS-Rp
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 22:22:35 -0500
Received: from mail-pj1-x102c.google.com ([2607:f8b0:4864:20::102c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <alistair23@gmail.com>)
 id 1xe24e-0002z4-Gs
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 22:22:33 -0500
Received: by mail-pj1-x102c.google.com with SMTP id
 98e67ed59e1d1-3b09a83d12aso166367a91.2
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 19:22:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797477751; x=1798082551; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=93X7TKLPQ4yw3atc8dw/A4IYho9FtLH1xYrlxAItRJE=;
 b=NLav5AReUN6EC/of0ghMXtKSRkI7l9lBlf68C3XgRxFHlpet2UPYUN1JryQj6Jdv+m
 5x7iL/V/ZYd/nbF0MFFnFCW9KAF1IWAZzBEG3gOeNSMTTNITUOxHDQJUNbEnM4K5kN/k
 Hr0fNRNVbIww8+TF9Jv0WQaGY/pD65zVaycwrMhlhnHNzNHuc2AIejBEcoOFvbn8aoi6
 +2KE3IC3Kxg/kWY8VE0f8PSCBS1r0lKayHh0aEVWSc0+Di6T0QOiSY+VE8RYlRkkgjYB
 buu6fHy0tmjyOOyV+pn9p0N67657adivWONk5HiK/2IIuJ1CH5rK9nH4z2eXjQgBNdct
 Dteg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797477751; x=1798082551;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=93X7TKLPQ4yw3atc8dw/A4IYho9FtLH1xYrlxAItRJE=;
 b=f6ay3qya1z2JDRO/K8i7qwe5CeVGN7tIl8Y1kUvAh8O/M3YDX3NYl79QFcjXwVlHy8
 c0uqJHQ5GT9/E4rZyehfvt8UZu2H/T0Prtplqo2U7CQLSmbqj8mFnukGf3HceX2u0NSq
 ufnEoqU8Sx6y907khEHJVZ2vlPIv7WkRRiCozsEiLJpB773LRYd0T33EmiFL2uv0ev1P
 Hc+8Y9SMEpcJwlFGUo2FS0z24su2PnrXPWH4Ce0YZapY7bc+bbTVAs8yaNUOdaZme4Fh
 x+odmGfbMTZ+ANscR6IA71YGx12omdN+xEOQP0wZvPj+iTmu4TsRk6Gr97fEW5qzL7HC
 YL/Q==
X-Gm-Message-State: AB4q+uEgewJ5vgD7xJWfCQ4FWfiuBb3KhVvg7Z9izLDT9+BdxMZ6GIYm
 hZy6nfwN+ihydJyI93USDcIs1MdeiktPd2W0Ygm3EfuBOia0kzuxOgO9+Mwx9K2m
X-Gm-Gg: AZFdTZcvyFcm7pHBKPuGQyfqIZk8r9o4jd7/uz6yNIe9s8rULEYYWZ5iqtRvnyLYMZQ
 2K1AqVHEbfuH7VTwdv55UYSgxpNnSM4EVVd19LyNlq8lPwK4D3XYRAWIt4DTUK6kSC5aXKvicr3
 sEwAqW4bed2wTt30i23kvPMUX/En7BuvOx0UnseZ6RG636QEogqUK3w3o3nc4DB+jWf2LR03a0Z
 fvEoQbNOFPWEm6BGF319Fiej2X3JWsClTyW6q+pVODASgz5FfvQvKCvpLRBOpYdoEYXXu1v7jVT
 ucxA/YOJ0lkjSxajBd/gGyNDZGMEWQZgskXzxMEJ5lwdwkabINXpULhkNergiFGKseSP9LzpRVF
 6f2E3TUmGgYufU3bloGPoEX2v/+CoJ2HXNRXVZFNL7EE6UYxKKCFe/6DSt/vgsa/iFb3Q5Z9eOn
 jBbTJREUvvgO+LyKubp4Y8eZbebI66ou2aqv2nkFa8kkemtD61ww/feW08haUlJlvY2AMWU+p+/
 hAtXHSyy3oFrKGyIY9C2IUudR1DxYy92aVLvfjs/VDC6JENfIqSRJP7INs+TFVh9Kio1FlY+nfY
 vUReSGPVWCj35tubRJ2LBp28a1Xn2D/Y6m5LTs7WcrnvPKZaCxCKfqzNSsYSQCLp39f3
X-Received: by 2002:a17:90b:1c8e:b0:3b4:a90:7f2e with SMTP id
 98e67ed59e1d1-3b96fe68a96mr341418a91.5.1797477751038; 
 Wed, 16 Dec 2026 19:22:31 -0800 (PST)
Received: from toolbx.alistair23.me ([159.196.41.205])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f509b9f049sm64426375ad.47.2026.12.16.19.22.28
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 19:22:30 -0800 (PST)
From: alistair23@gmail.com
X-Google-Original-From: alistair.francis@wdc.com
To: qemu-devel@nongnu.org, mst@redhat.com, tangtao1634@phytium.com.cn,
 alistair.francis@wdc.com
Subject: [PATCH 2/3] hw/pci/pcie_doe: Add a bounds check before memcpy
Date: Thu, 17 Dec 2026 13:20:13 +1000
Message-ID: <20261217032014.1498380-3-alistair.francis@wdc.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261217032014.1498380-1-alistair.francis@wdc.com>
References: <20261217032014.1498380-1-alistair.francis@wdc.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::102c;
 envelope-from=alistair23@gmail.com; helo=mail-pj1-x102c.google.com
X-Spam_score_int: -17
X-Spam_score: -1.8
X-Spam_bar: -
X-Spam_report: (-1.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 FREEMAIL_ENVFROM_END_DIGIT=0.25, FREEMAIL_FROM=0.001,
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
X-Spam-Status: No, score=-21.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Alistair Francis <alistair.francis@wdc.com>

Before we memcpy() the response to the read_mbox let's perform a bounds
check to make sure we aren't going to overflow the buffer.

https://gitlab.com/qemu-project/qemu/-/work_items/3506
Signed-off-by: Alistair Francis <alistair.francis@wdc.com>
---
 include/hw/pci/pcie_doe.h |  2 +-
 hw/pci/pcie_doe.c         | 12 ++++++++----
 2 files changed, 9 insertions(+), 5 deletions(-)

diff --git a/include/hw/pci/pcie_doe.h b/include/hw/pci/pcie_doe.h
index 4bd49bb5ae65..edbed76b86e8 100644
--- a/include/hw/pci/pcie_doe.h
+++ b/include/hw/pci/pcie_doe.h
@@ -122,6 +122,6 @@ void pcie_doe_write_config(DOECap *doe_cap, uint32_t addr,
                            uint32_t val, int size);
 uint32_t pcie_doe_build_protocol(DOEProtocol *p);
 void *pcie_doe_get_write_mbox_ptr(DOECap *doe_cap);
-void pcie_doe_set_rsp(DOECap *doe_cap, void *rsp);
+bool pcie_doe_set_rsp(DOECap *doe_cap, void *rsp);
 uint32_t pcie_doe_get_obj_len(void *obj);
 #endif /* PCIE_DOE_H */
diff --git a/hw/pci/pcie_doe.c b/hw/pci/pcie_doe.c
index a918b1ecbf45..a2a2cb099dad 100644
--- a/hw/pci/pcie_doe.c
+++ b/hw/pci/pcie_doe.c
@@ -73,9 +73,7 @@ static bool pcie_doe_discovery(DOECap *doe_cap)
         rsp.next_index = index + 1;
     }
 
-    pcie_doe_set_rsp(doe_cap, &rsp);
-
-    return true;
+    return pcie_doe_set_rsp(doe_cap, &rsp);
 }
 
 static void pcie_doe_reset_write_mbox(DOECap *st)
@@ -146,12 +144,18 @@ void *pcie_doe_get_write_mbox_ptr(DOECap *doe_cap)
  * This might be called in self-defined handle_request() if a DOE response is
  * required in the corresponding protocol
  */
-void pcie_doe_set_rsp(DOECap *doe_cap, void *rsp)
+bool pcie_doe_set_rsp(DOECap *doe_cap, void *rsp)
 {
     uint32_t len = pcie_doe_get_obj_len(rsp);
 
+    if (doe_cap->read_mbox_len + len > PCI_DOE_DW_SIZE_MAX) {
+        return false;
+    }
+
     memcpy(doe_cap->read_mbox + doe_cap->read_mbox_len, rsp, len * DWORD_BYTE);
     doe_cap->read_mbox_len += len;
+
+    return true;
 }
 
 uint32_t pcie_doe_get_obj_len(void *obj)
-- 
2.56.1


