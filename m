Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8A8A606A31A
	for <qemu-devel@archiver.kernel.org>; Tue, 22 Dec 2026 01:04:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iFYmVFLX
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfoC6-0004d1-82; Mon, 21 Dec 2026 19:57:34 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alistair23@gmail.com>)
 id 1xfoBy-0004CD-GS
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 19:57:30 -0500
Received: from mail-pf1-x436.google.com ([2607:f8b0:4864:20::436])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <alistair23@gmail.com>)
 id 1xfoBw-0005nw-LG
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 19:57:26 -0500
Received: by mail-pf1-x436.google.com with SMTP id
 d2e1a72fcca58-8e0bcaeed37so248796b3a.0
 for <qemu-devel@nongnu.org>; Mon, 21 Dec 2026 16:57:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797901043; x=1798505843; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=k1GUf6QBcptN5iu25O1VAF2j3zkUlCLUCSCIVdIkeQA=;
 b=iFYmVFLXy1g3Au7+G1X6CMHw+/gDolj/iPf2b86mRFQ6hRtxiFtfI66dKX9UftCJwO
 FYChouEpHir/dlYy9m/i4SjUWyBicxsTO6HLntYwTz4T3Io/r6extsimEMfgIyg2pr0I
 FJqx7RAkt42I6SkaD4cjaDFG/IEDgOgOrQRD7NxeEH3lnApqZ2CsM2YTqCqaNTxs/DxR
 pPScXyQ8PM1N00IQvTE3yRT2kLkbjsTFsyAjowWRN4y+0wuPjcAWEGT2uIH1aVxBFAlD
 zMBJAk7ng0kfgssRZmHnYH6rimasK9EQV8UtjvHkS+3A0DQt+P5B1N5l/nb+NipvXbzo
 UwqA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797901043; x=1798505843;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=k1GUf6QBcptN5iu25O1VAF2j3zkUlCLUCSCIVdIkeQA=;
 b=OOJfPrg7aglm4uCUF9fNkcTo+yNdyH30jGag/oTSm/NkKlturLCcHnXmT9BZmzJJvA
 JjiEbvaLOn5+xwzdl3JHpvB1TAgHHhg+vz0LunAo5P21DzmXoHsPwdcLMqsEgeQX3UXI
 yGuthbYP2m2ZTPYr/oBDiiQxH81oX36VHuVb3axxMFT7lSrptbLKE7KlCY/CrS7Sbz4f
 UeN33WlXaTayCuN+uUFSdG3BuW7Beprt7nB0PtUF91y2MdGizhYrcT6udUCg9Z4LFWZL
 osNgEawIeaaiQidCa/rLL7+I7x7vQoD6lVqUsam1XdY+L0arl/EQGLbWZ1HWnFNCnvkB
 x9ng==
X-Gm-Message-State: AB4q+uE551/3oaNKEz4gKbi+VsGq8UolEUrfEX7jXhdLtwTIKvH3h97m
 WIpD696PXNOUnv2U75N2K+Yf2PEEigrK5dAZnqTNKJ73YhpoT2VU1q8hImUJG8YX
X-Gm-Gg: AZFdTZdF7rZFamMaCrjUV8G6jx5hSAMeFoF/p9VsPyQarKNtZ9x4mkT9Al0u7cfcWME
 DWw4VNClLIpeslWWEZ7Do5F03eHGZUzt4mu2QZmF8M9zRrvtfFDsKRt1NA0mgWPjsUCBvyyQZL5
 AFhhkQOe2J9HEw4MVwZkK7GO1yTk8S53CgvrL6tovPpkQ0ZKYBFdey4rh7Us7bA6DQKi0ci2k3Y
 l3YeP2PwyxJhGxpaIqI7qlT8rihjOXOOt17qPyVWPBfxx4nddL80ffovctoXr6AVT/0ZgFVx2N3
 ylJC5EOErUy4zIsR+qQrY4F/17xFcBwDqYxajJhJ1oU6uMd/lyq0vBrN4IrrWtWnSt+PRW0n60v
 fyYynXoVdeWr8grJesvEr6OxS/20QoYElCFGXj1q5FO7A5vMswGSNickQB4QQr4rdS5Br5WTsS7
 CPzpY03/CdroPP9CUTNuyHw09moV1EFAVe4vIEwUluCuUthFtLoQromUTSgaLg6eEsNAU7RdN8S
 4IZYaN9GwqwY+UTqEOc9bEH+G72E1/afYBYamXvyYLuimI4rNNLE9nqlfStiWzsi+/Xsf/nJuEt
 aVjjwr6tfncMNKe6xuhpVCPIRT1dAd33mFo5mQZfy6+hAK9f3sKkTHb/xkssgyke41NIEnI2TO6
 RB9XDT2pDAN1AUA==
X-Received: by 2002:a05:6a00:ae1b:b0:8f2:2769:31ba with SMTP id
 d2e1a72fcca58-8f274dd6145mr325132b3a.28.1797901043176; 
 Mon, 21 Dec 2026 16:57:23 -0800 (PST)
Received: from toolbx.alistair23.me ([159.196.41.205])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8f2462533ccsm6735806b3a.28.2026.12.21.16.57.20
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 16:57:22 -0800 (PST)
From: alistair23@gmail.com
X-Google-Original-From: alistair.francis@wdc.com
To: qemu-devel@nongnu.org
Cc: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 Alistair Francis <alistair.francis@wdc.com>,
 Chao Liu <chao.liu@processmission.com>,
 LIU Zhiwei <zhiwei_liu@linux.alibaba.com>
Subject: [PULL 81/91] target/riscv: remove fault_pte_addr from
 get_physical_address()
Date: Tue, 22 Dec 2026 10:51:12 +1000
Message-ID: <20261222005122.284896-82-alistair.francis@wdc.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261222005122.284896-1-alistair.francis@wdc.com>
References: <20261222005122.284896-1-alistair.francis@wdc.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::436;
 envelope-from=alistair23@gmail.com; helo=mail-pf1-x436.google.com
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>

The fault_pte_addr is a parameter used exclusively to write
env->guest_phys_fault_addr, a field that is used to write mtval2/htval
during guest pague faults.  There's no other use for it.

Remove it. get_physical_address() now uses env->guest_phys_fault_addr
directly.  This simplification makes it clearer to see when and how
guest_phys_fault_addr is set.

Signed-off-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Reviewed-by: Alistair Francis <alistair.francis@wdc.com>
Reviewed-by: Chao Liu <chao.liu@processmission.com>
Reviewed-by: LIU Zhiwei <zhiwei_liu@linux.alibaba.com>
Message-ID: <20261216003935.8783-6-daniel.barboza@oss.qualcomm.com>
Signed-off-by: Alistair Francis <alistair.francis@wdc.com>
---
 target/riscv/tcg/cpu_helper.c | 26 +++++++++-----------------
 1 file changed, 9 insertions(+), 17 deletions(-)

diff --git a/target/riscv/tcg/cpu_helper.c b/target/riscv/tcg/cpu_helper.c
index cc10fc5a2acd..9382619370ce 100644
--- a/target/riscv/tcg/cpu_helper.c
+++ b/target/riscv/tcg/cpu_helper.c
@@ -1081,9 +1081,6 @@ static bool check_svukte_addr(CPURISCVState *env, vaddr addr)
  * @physical: This will be set to the calculated physical address
  * @prot: The returned protection attributes
  * @addr: The virtual address or guest physical address to be translated
- * @fault_pte_addr: If not NULL, this will be set to fault pte address
- *                  when a error occurs on pte address translation.
- *                  This will already be shifted to match htval.
  * @access_type: The type of MMU access
  * @mmu_idx: Indicates current privilege level
  * @first_stage: Are we in first stage translation?
@@ -1093,7 +1090,6 @@ static bool check_svukte_addr(CPURISCVState *env, vaddr addr)
  */
 static int get_physical_address(CPURISCVState *env, hwaddr *physical,
                                 int *ret_prot, vaddr addr,
-                                hwaddr *fault_pte_addr,
                                 int access_type, int mmu_idx,
                                 bool first_stage, bool two_stage,
                                 bool is_debug, bool is_probe)
@@ -1258,14 +1254,12 @@ static int get_physical_address(CPURISCVState *env, hwaddr *physical,
 
             /* Do the second stage translation on the base PTE address. */
             int vbase_ret = get_physical_address(env, &vbase, &vbase_prot,
-                                                 base, NULL, MMU_DATA_LOAD,
+                                                 base, MMU_DATA_LOAD,
                                                  MMUIdx_U, false, true,
                                                  is_debug, false);
 
             if (vbase_ret != TRANSLATE_SUCCESS) {
-                if (fault_pte_addr) {
-                    *fault_pte_addr = (base + idx * ptesize) >> 2;
-                }
+                env->guest_phys_fault_addr = (base + idx * ptesize) >> 2;
                 return TRANSLATE_G_STAGE_FAIL;
             }
 
@@ -1543,13 +1537,11 @@ static int get_physical_address(CPURISCVState *env, hwaddr *physical,
             int gpa_prot;
             hwaddr gpa_paddr;
             int gpa_ret = get_physical_address(env, &gpa_paddr, &gpa_prot,
-                                               pte_gpa, NULL, MMU_DATA_STORE,
+                                               pte_gpa, MMU_DATA_STORE,
                                                MMUIdx_U, false, true,
                                                is_debug, false);
             if (gpa_ret != TRANSLATE_SUCCESS) {
-                if (fault_pte_addr) {
-                    *fault_pte_addr = pte_gpa >> 2;
-                }
+                env->guest_phys_fault_addr = pte_gpa >> 2;
                 return TRANSLATE_G_STAGE_FAIL;
             }
         }
@@ -1674,13 +1666,13 @@ bool riscv_cpu_translate_for_debug(CPUState *cs, vaddr addr,
     int prot;
     int mmu_idx = riscv_env_mmu_index(&cpu->env, false);
 
-    if (get_physical_address(env, &phys_addr, &prot, addr, NULL, 0, mmu_idx,
+    if (get_physical_address(env, &phys_addr, &prot, addr, 0, mmu_idx,
                              true, env->virt_enabled, true, false)) {
         return false;
     }
 
     if (env->virt_enabled) {
-        if (get_physical_address(env, &phys_addr, &prot, phys_addr, NULL,
+        if (get_physical_address(env, &phys_addr, &prot, phys_addr,
                                  0, MMUIdx_U, false, true, true, false)) {
             return false;
         }
@@ -1799,7 +1791,7 @@ bool riscv_cpu_tlb_fill(CPUState *cs, vaddr address, int size,
     if (two_stage_lookup) {
         /* Two stage lookup */
         ret = get_physical_address(env, &pa, &prot, address,
-                                   &env->guest_phys_fault_addr, access_type,
+                                   access_type,
                                    mmu_idx, true, true, false, probe);
         /*
          * A G-stage exception may be triggered during two state lookup.
@@ -1820,7 +1812,7 @@ bool riscv_cpu_tlb_fill(CPUState *cs, vaddr address, int size,
             /* Second stage lookup */
             im_address = pa;
 
-            ret = get_physical_address(env, &pa, &prot2, im_address, NULL,
+            ret = get_physical_address(env, &pa, &prot2, im_address,
                                        access_type, MMUIdx_U, false, true,
                                        false, probe);
 
@@ -1858,7 +1850,7 @@ bool riscv_cpu_tlb_fill(CPUState *cs, vaddr address, int size,
         }
     } else {
         /* Single stage lookup */
-        ret = get_physical_address(env, &pa, &prot, address, NULL,
+        ret = get_physical_address(env, &pa, &prot, address,
                                    access_type, mmu_idx, true, false, false,
                                    probe);
 
-- 
2.56.1


