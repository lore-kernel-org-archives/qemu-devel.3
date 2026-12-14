Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77CE9606A329
	for <qemu-devel@archiver.kernel.org>; Mon, 14 Dec 2026 16:30:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LDXThdGM;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dN3eCtN/
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xd8vr-0003MJ-Ve; Mon, 14 Dec 2026 11:29:48 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xd8vq-0003LA-7w
 for qemu-devel@nongnu.org; Mon, 14 Dec 2026 11:29:46 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xd8vo-0006KU-6e
 for qemu-devel@nongnu.org; Mon, 14 Dec 2026 11:29:45 -0500
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BEGB9hP396755
 for <qemu-devel@nongnu.org>; Mon, 14 Dec 2026 16:29:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=qcppdkim1; bh=uo+NDl2p2np
 k4wa38FNrjp0A1NVg8TLuISdUnqbwMLY=; b=LDXThdGMGM5XyHQX4gsZAX/bUhu
 h5R1/HNRGt//0VU6XCMbzIYPGhO8ViutuvPUefK4/Xgx+mphOHGcKwWYrOnIEMOF
 Vgjf3bA2hlgqozeRw6HASkeOCoHkDFWs5qSIMwJprzemowV5w+dVSyPg3OcCmART
 FaXe54ZFPbzxyy8mnZk9n9hDcU2ULI0apNNQxDlJPVFYLA5oOnNaKMSgNnIu6YuE
 vIflUFmI0rrMaXc/W66XdcHnXHwb18tSqDcsYmPEHbtlaKAfacS1Jhnv45QUPFla
 eJ6nC/x+w0c681+SJhLwqIaQecP46Hvn6rz7ppvuKAtgdZuKbOggL08WFiA==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com
 [209.85.222.198])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjegchey5-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Mon, 14 Dec 2026 16:29:42 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id
 af79cd13be357-94b03c45677so360584985a.0
 for <qemu-devel@nongnu.org>; Mon, 14 Dec 2026 08:29:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797265782; x=1797870582; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=uo+NDl2p2npk4wa38FNrjp0A1NVg8TLuISdUnqbwMLY=;
 b=dN3eCtN/dQJdAMgFD+Bk8+wgeAC9mdblikMxF7z9HmUOF50PB7x5etTmCGdWE5yaNA
 F+bRkzp1GHrGqXByPrxGBpRZxliGvJmW2CyGNa7GAqaWkeHowNAlz5ZfPDbuHhD/5r/n
 NGwFVjU1Y8sGHdkmiB8Fn9gDd+xatca4QoKs/AeQZLAn9LKW8ZBcpWLTXTI5zMIuOZwd
 La0WlwaEeQmY5ZJmtRLH/aVKFqMV1kzNJsJzriAcuKUCh1CFpODDe7la4vs8sfJpX1cg
 OHYDj98wkWPeL/xr6TFfzFlPsT5sxlgqt9oSfPQJSAiyRI8q7XnEf/dlRXeeN6/79tSL
 JyVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797265782; x=1797870582;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=uo+NDl2p2npk4wa38FNrjp0A1NVg8TLuISdUnqbwMLY=;
 b=VUci55PUxoT+9GTJ0dDWBq0FHtHOTV9q128knDQOeAC3GLiFc0hBw1P+v881fy3Rsu
 qX9jbeH4XCJLh0KKbg15v78pDzT7uquYFZr4CCuR1Aq2bJlBuWx9eHtcyGTAUE302z8S
 EKXGkc6G7FKh4JWsZDzRdpigRqlmdxfBtarDkclwhc0Z8uOJlp6xh/ptbFDi8JdIB8wM
 e8IFOoSG1fMyY859IQWyyzddMKhAfRJ5s0Q515fcYwojFsqXMV24PW90Rg93poDLXk0r
 fgQm/TdAKHm0RtNv9usd97KBB/CfDgLVOK6MQtCP9Dp9wwBuj6M9hwljlE6x8Q3DUAS1
 RJ0Q==
X-Gm-Message-State: APuU4Z+Z/ob5j/WITEgnDxUMsNAuIisnxyyd0VDOTYcImrcRr0j1rzEx
 p6K9B3Fgs07rAR2lXNB7S8awpK4D9m7H5DE5lWaSS09Os5l6sXdhayB7lua5+q2h384pSOasC8Y
 GgnsBXZnP02iLJBDmjI4pvgyEuTW5pnXGppAtb+bcRpVob5BP0z2RGsS8yLnNtcp4nQ==
X-Gm-Gg: AZFdTZcZQFCfCy2txksR+7YSGUyaJ2BAs3HOtnWY+gSCigsvDBOONUXympsNOrto4SR
 hTdVjnShY8/0S6wD84iqwdEgUlJ6ylLwe31gy1KPsb76gUx+RuezgaEwoyfxJ1s2Sef7sVYeHqy
 SR4OqYg5Ak9aME9ey1vZaMG/n+S6PIWq3D4aGZaWGvZhB6R/O37f3Z0JDiwZ+MHYs3+9s51eQeC
 WzrwQKglaozsFVAWGo4oN4NXgXPXD25/ULdDHHCD2RYVDPZJUM+XUZQdUAXP9yyWLyWeXuSTFR2
 8kc2dsd7dplKr/Q1igBeeNZ/QWCjR5/xsLcc6+2oEZZ7ijS0PavX9/yVr99cfXc4nv12/HfyAfR
 gcyETWcVT+tRuWTNZ5/CK2XbPYGV8oCaGgkadc+bj8exR1TRNp68rmmB4q+UV284IJAFSroqBY5
 ehUghhwW2ZsFudKWydeylqQZUYIScFv+b/DhtTxvD7Wg==
X-Received: by 2002:a05:620a:2a08:b0:94c:998a:1214 with SMTP id
 af79cd13be357-94c998a1452mr486863385a.75.1797265781714; 
 Mon, 14 Dec 2026 08:29:41 -0800 (PST)
X-Received: by 2002:a05:620a:2a08:b0:94c:998a:1214 with SMTP id
 af79cd13be357-94c998a1452mr486857885a.75.1797265781181; 
 Mon, 14 Dec 2026 08:29:41 -0800 (PST)
Received: from QCOM-UWl2o8bcGT.qualcomm.com (189-68-253-95.dsl.telesp.net.br.
 [189.68.253.95]) by smtp.gmail.com with ESMTPSA id
 af79cd13be357-94c229b3a5csm439303785a.6.2026.12.14.08.29.39
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 08:29:40 -0800 (PST)
From: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
To: qemu-devel@nongnu.org
Cc: qemu-riscv@nongnu.org, alistair.francis@wdc.com, liwei1518@gmail.com,
 zhiwei_liu@linux.alibaba.com, chao.liu@processmission.com,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 Palmer Dabbelt <palmer@dabbelt.com>
Subject: [PATCH v2 05/11] target/riscv: remove fault_pte_addr from
 get_physical_address()
Date: Mon, 14 Dec 2026 13:29:17 -0300
Message-ID: <20261214162923.3653-6-daniel.barboza@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261214162923.3653-1-daniel.barboza@oss.qualcomm.com>
References: <20261214162923.3653-1-daniel.barboza@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: 7XO-Wd_jFr83Ca91mEzVUZAlaOqglFUL
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA2NSBTYWx0ZWRfX1INzA8eZX7Ky
 tftp3l3u8ix2wiZeg4QmCLm+DRalnvqvk63Xv97J5YYYdaZT2MUMtWXOUUTi7MlcL4GfL/r8ylH
 jOWZGBhsg+qY3rXCv/p+1LOwVdFX8uWVAcp1Iz+RJHKo71DlvwD9O7U3184IgS/158OQ5TA8maj
 E87lEjyNLkhnrBbC5a3OQLULMQhCOUK0b9dYd0lRukRNCQBUBlOJcs6Vigxi0BTYnyehCeoIjHB
 HeRDI43Kymv4E15XNN93sLmY1sJE7LURLfcV150+y61ofaNd14MiVseJ72lxiDHihshQAbA8IkL
 xrYj9PJ+EOd1lAYq6uj5ZrGPiRqnInJIoBk6axGVhupuP7XLOswL29dmg6CrodqY3Dhs9Vs9Jay
 MqgS8jlaxXLm2B2gWvOw5YHFOiEfplyVg4QGPLUZGsbq5eTHaqxz6moCyBETpREV1joDMCN2aqz
 LE9IGNYfmCzNdco9yXQ==
X-Authority-Analysis: v=2.4 cv=cssOAF4i c=1 sm=1 tr=0 ts=6b201976 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=NtVUOMCVa3bbQ7DgozQNHA==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=EUspDBNiAAAA:8
 a=JF9118EUAAAA:8 a=FRSEYCzRAAAA:8 a=SRrdq9N9AAAA:8 a=EN1iUlGgzw2Tkfjygz4A:9
 a=NFOGd7dJGGMPyQGDc5-O:22 a=xVlTc564ipvMDusKsbsT:22 a=H4N_Y-AU75W7NKDNhZlT:22
X-Proofpoint-ORIG-GUID: 7XO-Wd_jFr83Ca91mEzVUZAlaOqglFUL
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA2NSBTYWx0ZWRfX8PNo+x6XcORT
 FUPQgAKDYqChYAD6qZC9aHlusXyLu6NGhnCunIT0GPpUajFrqQ2CJa9YLYnHNnOrMzl22oGlSLK
 TLpvamaUh1h3nzp1eEipMLuLhEDg29s=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 adultscore=0 clxscore=1015 malwarescore=0
 priorityscore=1501 impostorscore=0 lowpriorityscore=0 bulkscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140065
Received-SPF: pass client-ip=205.220.168.131;
 envelope-from=daniel.barboza@oss.qualcomm.com; helo=mx0a-0031df01.pphosted.com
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
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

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


