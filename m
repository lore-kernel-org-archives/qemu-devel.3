Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8737606A689
	for <qemu-devel@archiver.kernel.org>; Tue, 22 Dec 2026 01:01:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=o/OuV7Gq
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfoBb-0003gR-2q; Mon, 21 Dec 2026 19:57:03 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alistair23@gmail.com>)
 id 1xfoBK-0002hi-0i
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 19:56:46 -0500
Received: from mail-pf1-x42e.google.com ([2607:f8b0:4864:20::42e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <alistair23@gmail.com>)
 id 1xfoBI-0000Cq-4D
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 19:56:45 -0500
Received: by mail-pf1-x42e.google.com with SMTP id
 d2e1a72fcca58-8e44359a6c7so115901b3a.0
 for <qemu-devel@nongnu.org>; Mon, 21 Dec 2026 16:56:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797901003; x=1798505803; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=USaECgzro18rGRGreKNqaekbziEnchxZNcQQQxhlVcc=;
 b=o/OuV7Gq92v5iaVrdgb7w8rjE6548vnpZYWO91O8HifJqY7hebZDXcO9Jwo3qaOodR
 dUQiSfNWiNsTIcv7jduKhRaZESnGiajeyaAkXqafDhQ9ZY0ShtahJLihwpfjIbmV1xC8
 xV57Gd+xJ/K6HGbcnPIA/7axdcx9/BYr7Sw3Al0va/DmwOK3mXjDZEgZYEvUTSd5InEq
 AMy7WX8fXemdkSJWlmJFE/zguB8UvonVc4p6FIZ9fvRsFIO8W9d+uqQe44+Dhl2FRATQ
 zv5YoQWFUluR0vENQd1UL9/xmxggxQvN9kCUMbqgxD1HyrNVBdYGpEu/JDz9ftEA/E6o
 QQ8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797901003; x=1798505803;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=USaECgzro18rGRGreKNqaekbziEnchxZNcQQQxhlVcc=;
 b=ntipg+GP4GmXx8HZn55HcPwK8QwtPt3CdCG2YCf2y3loAt+T1SlomDsT+IIEG/pa0d
 RUWA28gV2vxTpxnxGNkOAcHZEDOmkVMdL/K2Wu5ON9gGLw82k7z4BIe4EiG16zBtzhe4
 v8B64rjyrrD0b1Qqw2ZaJ/jSvJy/xfN30n0lJSrF3LLtnJE9Bqsk0PwL/JgyKGO8bcsw
 PI+tr1UJuLvTlHHsml35befSqWXXj0+zVbyrQGjTlrX6YSaaxKh3cINV87sKqGV+sWwK
 vm96Do9Fr4OYj+KKdK0pl/mx4pMhvPNAjI/coTgzA4f4wzG8HfNmVl3dAzv/MUPutwAg
 rbgg==
X-Gm-Message-State: AB4q+uG2+PeqHPp918gVJESvD95bYSvOyhShBjsx5Wd0mJcBCmaq5f/k
 AZQhpqmvRJM6gV1Z07tr73VN/AGhtDiNHjIDwiZ2OfPCgEArEENb8ieiBF+wN+r3
X-Gm-Gg: AZFdTZfKp5dpVFcde/OAsFE6jNrZ1bIjHtkj7iBAsOU3OMVhsku0MQiN0EAbPASafho
 Xcz+HzARgAdWeWd9vZHpBgxFg7O/GPpxZqRW7mEh8y4P1m/iFA7bHp9pUQdBwkmSOO/HrlPvcBs
 Xe1FpyBHLFCweR7pktwNmqqTH4Vjrk4wiEEN6YpA/yNWiXh2tUHuLzPbXqqJaF+p5ulYZkpUL6J
 UMuFZISsoZaO0yr3hNLcYCJcpC5VDlKwluYm9P7C7mx7Ek2I4HwZaPDJCcUkGiS57sUVT7Iz4/F
 zNgncQOHBAfYB0EAOMILTM2ixKSTOeeQPFgEuTmnBBlv1gQDYEujw50FyZsREcZNcEAy1Mdksrz
 UIJiyy58xXfjlgAjou7wrAclyHNMTECUXJYxjrQs2uAwkLmPeOUu9+6eVDMNUcGBGN1hDSZEgik
 ipyemNHRknwQs5X9GU4mSVFOIghlP2KVlR4TCy/jkiiPD3HWMDB5BgOUqt/pouSyusI7UDyCMiK
 i0UpwgUv3bgcwqeBYZfPBKfjE0qZRGJf0e2axFTLR2BfhHN+9UiFcC1unaRpjZ+eOLASbqfbAF6
 DEfhPfmrZ3w/IiIG2ByG5FMQD5cKlPZ48jicBoKWEg+PuVFlaCmqOXKqMof1Itt2Bsuw
X-Received: by 2002:a05:6a00:27a1:b0:898:22b4:c8c8 with SMTP id
 d2e1a72fcca58-8f274c0c3cbmr369659b3a.2.1797901002625; 
 Mon, 21 Dec 2026 16:56:42 -0800 (PST)
Received: from toolbx.alistair23.me ([159.196.41.205])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8f2462533ccsm6735806b3a.28.2026.12.21.16.56.40
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 16:56:42 -0800 (PST)
From: alistair23@gmail.com
X-Google-Original-From: alistair.francis@wdc.com
To: qemu-devel@nongnu.org
Cc: Zephyr Li <fritchleybohrer@gmail.com>,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 Alistair Francis <alistair.francis@wdc.com>
Subject: [PULL 67/91] target/riscv/kvm: Limit SBI DBCN transfers to 4 KiB
Date: Tue, 22 Dec 2026 10:50:58 +1000
Message-ID: <20261222005122.284896-68-alistair.francis@wdc.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261222005122.284896-1-alistair.francis@wdc.com>
References: <20261222005122.284896-1-alistair.francis@wdc.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::42e;
 envelope-from=alistair23@gmail.com; helo=mail-pf1-x42e.google.com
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

From: Zephyr Li <fritchleybohrer@gmail.com>

DBCN console read and write use a guest-provided byte count directly as
the size of a g_malloc0() allocation. An oversized request can therefore
make QEMU allocate excessive host memory or terminate on allocation
failure.

Cap each bulk transfer at 4 KiB before allocating the buffer or calling
the character backend. DBCN permits partial transfers, so the existing
return path reports the actual progress and the caller can retry the
remainder. Zero-length requests and WRITE_BYTE are unchanged.

Choose 4 KiB as a bounded transfer size consistent with QEMU's memory
allocation guidelines for small allocations. Linux's DBCN read and
write helpers already limit each SBI request to the remainder of the
current page. For guests using 4 KiB base pages, this cap accommodates
the largest request issued by these helpers without additional
size-based truncation, while keeping the backend length within its
int range.

The 4 KiB cap is a QEMU implementation limit, not an SBI-defined
request-size restriction or a dependency on the host or guest page size.

Fixes: a6b53378f537 ("target/riscv/kvm: implement SBI debug console (DBCN) calls")
Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/4431
Signed-off-by: Zephyr Li <fritchleybohrer@gmail.com>
Reviewed-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Message-ID: <20261111015724.47594-1-fritchleybohrer@gmail.com>
Signed-off-by: Alistair Francis <alistair.francis@wdc.com>
---
 target/riscv/kvm/kvm-cpu.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/target/riscv/kvm/kvm-cpu.c b/target/riscv/kvm/kvm-cpu.c
index 697248141cf7..86c411facc4a 100644
--- a/target/riscv/kvm/kvm-cpu.c
+++ b/target/riscv/kvm/kvm-cpu.c
@@ -1877,7 +1877,11 @@ static void kvm_riscv_handle_sbi_dbcn(CPUState *cs, struct kvm_run *run,
     switch (run->riscv_sbi.function_id) {
     case SBI_EXT_DBCN_CONSOLE_READ:
     case SBI_EXT_DBCN_CONSOLE_WRITE:
-        num_bytes = run->riscv_sbi.args[0];
+        /*
+         * DBCN allows partial transfers. Limit each call to 4 KiB so the
+         * guest cannot request an unbounded host allocation.
+         */
+        num_bytes = MIN(run->riscv_sbi.args[0], 4096);
 
         if (num_bytes == 0) {
             run->riscv_sbi.ret[0] = SBI_SUCCESS;
-- 
2.56.1


