Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56E4E606A31D
	for <qemu-devel@archiver.kernel.org>; Thu, 17 Dec 2026 03:22:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JzHtfq+g
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xe24g-0007HE-J0; Wed, 16 Dec 2026 22:22:34 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alistair23@gmail.com>)
 id 1xe24d-0007Gt-EM
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 22:22:32 -0500
Received: from mail-pl1-x636.google.com ([2607:f8b0:4864:20::636])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <alistair23@gmail.com>)
 id 1xe24b-0002Jp-Jl
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 22:22:31 -0500
Received: by mail-pl1-x636.google.com with SMTP id
 d9443c01a7336-2f046b0adc0so1533935ad.1
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 19:22:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797477748; x=1798082548; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=f3wTmzfwqpyZUtcUVUQeP1vdH6bPZI6vu+mNFdDVLOA=;
 b=JzHtfq+gi+Kib/r5EMEa+OS8pNKzQbTTbZ98ouY5O1yjG1MXr4tRLHwqNQiaSE95jh
 DU3iOBNa01n5j3ipNPF1v13Tk/8TtfpyAhOTIkmR3xy7IWRbUBWSbuKqgMgAMAM8Drs+
 w5rPc8FKf0TH1vWML4S0ctEA6MGIpQGhEo1ocJCDnCjObuclsnZhPaFIJAYHavb3iY2v
 EhP4GPyFe1frShnX/ZXtn+r1WEq2FsDmV/wLRAFn/Ch5vU81RNuIe2jBiCBM9Yw4Y5al
 wD7FmpJWzZwQmLO4aP+GAiGb4SpAZ/+3ZbimLNOm1EQAvfxEr6lsfHoZobXA4sbYx6/i
 LsKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797477748; x=1798082548;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=f3wTmzfwqpyZUtcUVUQeP1vdH6bPZI6vu+mNFdDVLOA=;
 b=nr1MLZDPrCVy5U3F11qVWpGVuOU2+LzzqjsuV9rFTWad8pCw9gG8KKeXqP0smGLmiQ
 Ti/nHOLIs2qihvaBYZ/zK0g4ODVCqP4BIzKkk2u3YXb0zIkJXykb54pTpg+TXPEq23FX
 FPdfW8ittr8euO+4Krt9rKzISlrLI7qr//qLTLzRDTXqn1UKfFHJ1hv2XwNN6BjoQjuq
 XX1eJIhWGt4baKOXZ6CtZzh1Loe/+eBC0v1mBUr3tAbltzAHPB8pHAUqKhb4ZF8A06hy
 60grxH3ic5maJusLcOOc3C8q9Zy1PxIMrOy4H0J09XOy9reOs3NIAddTF0LWdq3yCgGO
 8gLA==
X-Gm-Message-State: AB4q+uEYB/Lof2ACdcuwN5xWepuswuboS8fiph1r27DP0ggZ7vcPfAJ/
 EMUPPGJs+e3NgCqg9oSMQ1/5GTjL2KVC8e4kbb162ZjyeB0YR9tbHbzCvCBVY0N8
X-Gm-Gg: AZFdTZefGeqXyuX/w511QE2DcRO2GEgp4P6p7u6uYRDqUJR9aZGHtqxYWNf5EG6juxk
 WX5q1PRIzQQ+PNZj+aKoVRYgmGYNYU7JcJCmEEL8lqt/PC2QYcHAzgvWez4rSuGZ3g7QKwsnv3z
 sXhDc1albFyj/WrPlQ4B5RfP6ZcAVAGZZ/lp//51DSALUvNWmFJC/KQrKKyTsYyaBjqhRWhW4Um
 vuDZAFZGawWgMJotGeThkzwf969wFQVOOWU3h5BIF+ylYnWgFxoR22IPdntywyUAF/9ZPE9C5xd
 iAPZooHYb3/oPkjmwxt74xFGI/zu7FwnSnn1r/WtCPHloLIRlMddDKjfq9YFffXxcfY+9A9iYOE
 6Gc4Q2ACGlSFojD6yUjbW0GgbZCPi8E1Dec81BByo4Qpx/46GKU83TPpbHlgTGLVuAg6qL0vnuE
 kGO5jMPJX15EllWdrFPw2+Isck+IzeeKua2E6EImBPDUFfdXf5VaqQZFLyvzICOfH0SgzUT+NLV
 2HJWBWej6KH5msF0Hmky8cYaEUoVP6gRcdqmpZZGy+WpOh77T7l0JFIz6T8DzSX2urA3xT6eQL/
 9j5Vu4MMCsj23PhGhKN6dZ6pkxCPgUFtW4O5Iy6b1QSuB41NXLUASO0o9l4gs1E8iAhk
X-Received: by 2002:a17:903:1a2b:b0:2f5:3d8a:63ea with SMTP id
 d9443c01a7336-2f548b4e176mr5166125ad.11.1797477748045; 
 Wed, 16 Dec 2026 19:22:28 -0800 (PST)
Received: from toolbx.alistair23.me ([159.196.41.205])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f509b9f049sm64426375ad.47.2026.12.16.19.22.24
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 19:22:27 -0800 (PST)
From: alistair23@gmail.com
X-Google-Original-From: alistair.francis@wdc.com
To: qemu-devel@nongnu.org, mst@redhat.com, tangtao1634@phytium.com.cn,
 alistair.francis@wdc.com
Subject: [PATCH 1/3] hw/pci/pcie_doe: Reject DOE_GO operations if already
 underway
Date: Thu, 17 Dec 2026 13:20:12 +1000
Message-ID: <20261217032014.1498380-2-alistair.francis@wdc.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261217032014.1498380-1-alistair.francis@wdc.com>
References: <20261217032014.1498380-1-alistair.francis@wdc.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::636;
 envelope-from=alistair23@gmail.com; helo=mail-pl1-x636.google.com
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

If a previous respose is still ready we should reject new DOE_GO
operations.

It is both wrong but also allows the guest to perform a buffer overflow
by starting multiple operations and overflowing the memcpy() in
pcie_doe_set_rsp().

Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/3506
Signed-off-by: Alistair Francis <alistair.francis@wdc.com>
---
 hw/pci/pcie_doe.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/hw/pci/pcie_doe.c b/hw/pci/pcie_doe.c
index 1bc2b4578163..a918b1ecbf45 100644
--- a/hw/pci/pcie_doe.c
+++ b/hw/pci/pcie_doe.c
@@ -214,7 +214,7 @@ static void pcie_doe_prepare_rsp(DOECap *doe_cap)
     int p;
     bool (*handle_request)(DOECap *) = NULL;
 
-    if (doe_cap->status.error) {
+    if (doe_cap->status.error || doe_cap->status.ready) {
         return;
     }
 
-- 
2.56.1


