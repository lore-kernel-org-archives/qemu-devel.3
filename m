Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B839F606A31A
	for <qemu-devel@archiver.kernel.org>; Thu, 10 Dec 2026 00:04:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gmvel39J;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ewPKgwsL
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbRby-00082Y-Jd; Wed, 09 Dec 2026 19:02:14 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xbRbk-0007vm-W6
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 19:02:01 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xbRbg-0004Xg-Qv
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 19:02:00 -0500
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B9IfKKl008979
 for <qemu-devel@nongnu.org>; Thu, 10 Dec 2026 00:01:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=qcppdkim1; bh=XTBsyoRR47d
 ++OeeiC/Dz4/HoUnaZk3qnozML+wC0t0=; b=gmvel39JSNJBUWDrur4+UMWbNJt
 kwKvJ2tDm1vSFJYIRkphkODnDl63do2QK6if77aMzSm1hRO1i2hV0Wjscc2+ahiQ
 aNS2kYcxU5Ami6hN7nOy36DK5L3a+imdNsy5nPyBoSWKbhzgNo8Tchtm6jGfoKqd
 4ou3vSHUn3kghlYPSnlRZHFWVFG3Geh+TmzKqjEWxYKYZP4QNGRISIgz356O/aXH
 tSLNVSsMct1YG/yBtwAxaoaQkaP6EdP281m80rGNxAh3H3LkeWRDFgZsryjbY/Om
 udt4qepc0QQweSlTy3zGaEfZMJ5gb4Y8GuDG45FLSxYf0Hr3U/ZgqRjM7Ww==
Received: from mail-qv1-f69.google.com (mail-qv1-f69.google.com
 [209.85.219.69])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfcg00yu3-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Thu, 10 Dec 2026 00:01:45 +0000 (GMT)
Received: by mail-qv1-f69.google.com with SMTP id
 6a1803df08f44-923d5f78210so636226d6.2
 for <qemu-devel@nongnu.org>; Wed, 09 Dec 2026 16:01:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796860905; x=1797465705; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=XTBsyoRR47d++OeeiC/Dz4/HoUnaZk3qnozML+wC0t0=;
 b=ewPKgwsLjVBeobajHAkcgPFCUXp4H4TY8bc9RFw40hKv2zzlliMgzJREMgA7y2du+P
 SR7qJJ1Nu/J7YkunWsWVi06Bqjs+phyXdR1MlXE3l/6K4yMRwqoPmEZ3bAHrEIRp2RhD
 83zCLWeS1+8NUxEt//nr/TyozQSc+7Jelqnwkc1djxcPIEh7RfFEUqNEYi67NTNhbKt6
 goC9L5MkDixyvf/v0Ydcfj3Hz+QxT/IgjmPQv1jvZmtafVj53ez77u9NMsg3vLuQrE2B
 LlK358DzwLcRrWWswAlAvOx9NF1GaYTWJgBjuh2peCm3J8XpU6gWsBboERYTPqznsngN
 IZUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796860905; x=1797465705;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=XTBsyoRR47d++OeeiC/Dz4/HoUnaZk3qnozML+wC0t0=;
 b=NmdSl05wfqjQY8/Rqi/slxZG+Fyn47PsONe4EIPk4aLcjtwcnit4gsTt3Uk8ynWDRT
 AJhovtjIIoXueed12E9C1VcUYw/11n/ubdo8hqbUmXQUJTWqYbAnnNgqC1hkNZB4gHGO
 +IahP5gveBIxVl2PLdevjposj5uG3QlfAOB+EqKNxwHtrw+pv1qwRlM7/JCmKxG2YQiG
 /loE3AJrKZA3x4NJwh++d9o1nKuvslWJbmOlOdWGIhuqU5k4mQGo53z9Kgb6w9xfYena
 avbgX0ajCBk1jnGDXDcaO7X10gr/Fnre1V4XafEYIN1Nxti0fWj1G2aSfrk+aGTH7bQY
 l8Wg==
X-Gm-Message-State: AB4q+uEKJ+LJoMbJSf8m5pZ9fTXSJmnNtG4RLCNVkA/A5FR1+YcH2dHH
 +WeyWAGZvFdmQcgJO3xnpvhYZg7k/XExizj9y11A4SbbSJw1xf2FZmheFjmRQZhxxCDrAvHm6hS
 dHMMvgMpRDBNtGqqAtBpK57FF5+zR7E9kaJ6o2f+NyrQJ2J1ooDfkGmoWIYaXAAdSVQ==
X-Gm-Gg: AZFdTZfQX512adqH1d0mX5EpHnj4zYPO7SEaLLY48gF/9Dz0o6q2kuaUIobIbOEWACL
 KxbHBKXk2GJCMqOyrqnZ+YUhwdVnofpRRd8ZiqY4Tcmf699xzPDyZHbREjuj0J8EkGTpTmCbORD
 iw8jkUSgyRgTP3+K5b5eT+dVvtgHlcg6Jd0N47BXLEvIVKCsVxgct5H9Em31zlU1TXeJUN/NdAm
 L3k2GPsjAlAMHBgnZXNXvnjlMLrKA9ZIcSeD8xsEi3XqDO+ebbcCGuugOEDCV6iccKneZsaIPJA
 eHvKlYkodmOnVPESpm8SXcLlVvvqbzsS9Z8bPiDy6D5X1bbydEV9JngCtllq3EpZYoh2MWIbBdC
 GZ2r+y1LmpnHKH6QKkxyj6oAS4NYnY1Jeg5i/4Vw7D1N6gkt7IxKLHCYpBAPu3yhIz1X5J99fUh
 zWlr/lI7bJbjo=
X-Received: by 2002:a05:6214:2481:b0:921:dbb3:b363 with SMTP id
 6a1803df08f44-923c36f98a5mr70557796d6.22.1796860905007; 
 Wed, 09 Dec 2026 16:01:45 -0800 (PST)
X-Received: by 2002:a05:6214:2481:b0:921:dbb3:b363 with SMTP id
 6a1803df08f44-923c36f98a5mr70550686d6.22.1796860898305; 
 Wed, 09 Dec 2026 16:01:38 -0800 (PST)
Received: from QCOM-UWl2o8bcGT.qualcomm.com ([152.250.131.216])
 by smtp.gmail.com with ESMTPSA id
 6a1803df08f44-923c3027d55sm29238246d6.5.2026.12.09.16.01.36
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 09 Dec 2026 16:01:37 -0800 (PST)
From: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
To: qemu-devel@nongnu.org
Cc: qemu-riscv@nongnu.org, alistair.francis@wdc.com, liwei1518@gmail.com,
 zhiwei_liu@linux.alibaba.com, chao.liu@processmission.com,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 Palmer Dabbelt <palmer@dabbelt.com>
Subject: [PATCH 05/12] target/riscv: remove fault_pte_addr from
 get_physical_address()
Date: Wed,  9 Dec 2026 21:01:11 -0300
Message-ID: <20261210000118.1212-6-daniel.barboza@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261210000118.1212-1-daniel.barboza@oss.qualcomm.com>
References: <20261210000118.1212-1-daniel.barboza@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: 4TDoiSZkQRXx4lPTjbR22Et8kABoXA-q
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA5MSBTYWx0ZWRfXwpFtv+hzaCDU
 q/OWa/eiz8y/8OjynchsqcgHyceAGfF+KhQqX8uYGg//n5oYzc2REzpRH13RFFeRWif1OwlakNw
 ibON4r1nNRMCGXUEj/K30uB225l2XL7nHhle7mLsXWIPUQfPQSAyhUlc3JhHLfpLdhwehI20vnB
 QBHdsj/OwiwHRaxqEA6vVilKG2TikYAtieGQndqEdWtQ1i7INM//GYVII2xZxFQ/WWzr84RhXYJ
 kNJp+3gQZDOm6AeJLXKlTKPhEA3T6ChwOyrlWQ8/ziS4J01xb0pzCNGjsJ/FRZC3lcCSgUE7cgX
 5kXZNvamiTF0muwZgmfo4kz4hqT6yu7Xl5Mf1k26JLDQwkRyZdoZTnkXeK1Uogj9HtJsXXm8e7D
 //DAdDxs09TvIIQObhQ/D9t9JH5yWEwgt/IUtPxVMcuIhTBHzcfFcYhO40qGZe6FLA0lDkdfcW6
 jWYOn6zeZ+5zv+4m8Rg==
X-Proofpoint-ORIG-GUID: 4TDoiSZkQRXx4lPTjbR22Et8kABoXA-q
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA5MSBTYWx0ZWRfX6KHTA7CbxShp
 oL6VxCttP6VPwTLg7yl6S3ull8/Zd6rJDBms7mxXcMKajR3Mmts1b35fcwMGI53Xm5IDgn3R5kC
 tonlao8cd7apOMykDPC3CyzSlcQRhFA=
X-Authority-Analysis: v=2.4 cv=FoiQbGrq c=1 sm=1 tr=0 ts=6b19ebe9 cx=c_pps
 a=wEM5vcRIz55oU/E2lInRtA==:117 a=wX2dV7Am6Ph+F2OxIKrMVQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=EUspDBNiAAAA:8
 a=EN1iUlGgzw2Tkfjygz4A:9 a=OIgjcC2v60KrkQgK7BGD:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 phishscore=0 clxscore=1015 impostorscore=0 adultscore=0
 malwarescore=0 bulkscore=0 suspectscore=0 priorityscore=1501
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090091
Received-SPF: pass client-ip=205.220.180.131;
 envelope-from=daniel.barboza@oss.qualcomm.com; helo=mx0b-0031df01.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=unavailable autolearn_force=no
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The fault_pte_addr is a parameter used exclusively to write
env->guest_phys_fault_addr, a field that is used to write mtval2/htval
during guest pague faults.  There's no other use for it.

Remove it. get_physical_address() now uses env->guest_phys_fault_addr
directly.  This simplification makes it clearer to see when and how
guest_phys_fault_addr is set.

Signed-off-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
---
 target/riscv/tcg/cpu_helper.c | 26 +++++++++-----------------
 1 file changed, 9 insertions(+), 17 deletions(-)

diff --git a/target/riscv/tcg/cpu_helper.c b/target/riscv/tcg/cpu_helper.c
index 33d6b41ceb..0689bb731e 100644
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
@@ -1252,14 +1248,12 @@ static int get_physical_address(CPURISCVState *env, hwaddr *physical,
 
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
 
@@ -1537,13 +1531,11 @@ static int get_physical_address(CPURISCVState *env, hwaddr *physical,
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
@@ -1668,13 +1660,13 @@ bool riscv_cpu_translate_for_debug(CPUState *cs, vaddr addr,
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
@@ -1793,7 +1785,7 @@ bool riscv_cpu_tlb_fill(CPUState *cs, vaddr address, int size,
     if (two_stage_lookup) {
         /* Two stage lookup */
         ret = get_physical_address(env, &pa, &prot, address,
-                                   &env->guest_phys_fault_addr, access_type,
+                                   access_type,
                                    mmu_idx, true, true, false, probe);
         /*
          * A G-stage exception may be triggered during two state lookup.
@@ -1814,7 +1806,7 @@ bool riscv_cpu_tlb_fill(CPUState *cs, vaddr address, int size,
             /* Second stage lookup */
             im_address = pa;
 
-            ret = get_physical_address(env, &pa, &prot2, im_address, NULL,
+            ret = get_physical_address(env, &pa, &prot2, im_address,
                                        access_type, MMUIdx_U, false, true,
                                        false, probe);
 
@@ -1852,7 +1844,7 @@ bool riscv_cpu_tlb_fill(CPUState *cs, vaddr address, int size,
         }
     } else {
         /* Single stage lookup */
-        ret = get_physical_address(env, &pa, &prot, address, NULL,
+        ret = get_physical_address(env, &pa, &prot, address,
                                    access_type, mmu_idx, true, false, false,
                                    probe);
 
-- 
2.43.0


