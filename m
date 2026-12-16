Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB620606A68E
	for <qemu-devel@archiver.kernel.org>; Wed, 16 Dec 2026 22:05:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=ohBRNxRV
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdx7X-0003F8-8S; Wed, 16 Dec 2026 17:05:11 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <uverma@linux.ibm.com>)
 id 1xdx7S-0003Cg-5z; Wed, 16 Dec 2026 17:05:07 -0500
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <uverma@linux.ibm.com>)
 id 1xdx7P-0008Ry-BU; Wed, 16 Dec 2026 17:05:05 -0500
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BGKUdi53431460; Wed, 16 Dec 2026 22:04:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=pp1; bh=0RIFEvh0ZK+ZMdHLv
 UJX0lSEeww6Q4SbU+h+rhF7x5g=; b=ohBRNxRVHXzJv5KEBoKTo3lNw0nGhmyYK
 jJYt8nYSB9AvgBdtxYNaq8OQeuIIibGBhfEedYRrBcHyYJHUimILbxU0/MLHFgko
 CNc06CuEWq1+ZEyi+KdcJvKWJ84WzEXt51l9P5VMRW3JkG3zMlPi73ekFpxjK1g3
 OHbeK9JJeRKa54JDoXMibBLCA/o2LBUjYKTZ2cmYNJNuT2+3iyXLhfujh/0x0MkK
 /j389yeVjglLirb583yGYFOm9SUZoh4nY5l9pLa6LDDzhDHswmyw1Z6+mSof54qc
 x3QsdmXfMeevgEIGot/mO9NMv/6sklMukZp83lc3stinUl+NKLUyA==
Received: from ppma13.dal12v.mail.ibm.com
 (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jgygfy8sw-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Wed, 16 Dec 2026 22:04:47 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
 by ppma13.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BGK8PQP3466510; Wed, 16 Dec 2026 22:04:46 GMT
Received: from smtprelay05.wdc07v.mail.ibm.com ([172.16.1.72])
 by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jkdcbcqp8-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Wed, 16 Dec 2026 22:04:46 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (smtpav03.dal12v.mail.ibm.com
 [10.241.53.102])
 by smtprelay05.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 6BGM4imC6947392
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 16 Dec 2026 22:04:44 GMT
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 46CF658068;
 Wed, 16 Dec 2026 22:04:44 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 1591C5803F;
 Wed, 16 Dec 2026 22:04:31 +0000 (GMT)
Received: from li-bd0dea4c-2912-11b2-a85c-e84940f94d2e.damusercontent.com
 (unknown [9.43.117.201])
 by smtpav03.dal12v.mail.ibm.com (Postfix) with ESMTP;
 Wed, 16 Dec 2026 22:04:30 +0000 (GMT)
From: Utkarsh Verma <uverma@linux.ibm.com>
To: qemu-devel@nongnu.org, qemu-ppc@nongnu.org,
 =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
Cc: Chinmay Rath <rathc@linux.ibm.com>,
 Harsh Prateek Bora <harshpb@linux.ibm.com>,
 Amit Machhiwal <amachhiw@linux.ibm.com>,
 Nicholas Piggin <npiggin@gmail.com>, BALATON Zoltan <balaton@eik.bme.hu>,
 Glenn Miles <milesg@linux.ibm.com>, Paolo Bonzini <pbonzini@redhat.com>,
 Bernhard Beschow <shentey@gmail.com>,
 Mark Cave-Ayland <mark.cave-ayland@ilande.co.uk>,
 Aditya Gupta <adityag@linux.ibm.com>, Utkarsh Verma <uverma@linux.ibm.com>
Subject: [RFC PATCH 02/20] target/ppc/cpu: make CPUArchState field target
 independent
Date: Thu, 17 Dec 2026 03:30:48 +0530
Message-ID: <20261216220106.1475167-3-uverma@linux.ibm.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261216220106.1475167-1-uverma@linux.ibm.com>
References: <20261216220106.1475167-1-uverma@linux.ibm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-ORIG-GUID: rx5Pr7mAZzHo-FbYYDjIBtpR_oQZI0PM
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA4NyBTYWx0ZWRfX0rUkQ07IlX9k
 +KvSxn3EslMU9j0bRjVtAAoHLT3gyo5KxN4utxMmjfDJ0/fwGrzcZTQ90waBm6z90mZM+eG07Fq
 r2/qR7ZgvfxnKyIPbu32SJbftc+9bSo=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA4NyBTYWx0ZWRfX0WQ+H/xkjGhX
 dlhgexmBwsnjQgCAaZ023i9hs+B+EBF1chelxiWgaNjNVhUwUOT7dNIaMQ5vcZ2oLpRh0mKpa19
 +gv2M4WNjjgbDvLwGmrVLKuBZwHU+UHSv+x8OI0OQYQASb9WCKF1zcbmFteH3JCFAUlGGXigJ66
 vOrv/QtL0CYtUllZFNpC9kslMwEVcd6ouapvqH4ysYFsevGkp2S9qshKrkZrLXmLpFx4btNNnhI
 qNVLhV5mnAHPHLh9Q/5kssQXT9+Mfw2tzAeSdvAkSLsozD9Rmb4AyUNthXwfnz+h2nnb6ecoPA7
 HMHSdJKGcviDqkUGVVgw7V9r5U6dT6+3EzfSv5m+w6EUdtci4xww5oDQROSIKPAxwLn1FaSCZHE
 XRdU7aRP4nSeXVIqTwNJNuKHnfsIArWG6EcciNzQ3UQeT60Q8GuUxBNjKVmB+/q9BYFFANSet5f
 DaA8V59J1zCiy8x1IEA==
X-Authority-Analysis: v=2.4 cv=PdVqFShd c=1 sm=1 tr=0 ts=6b230aff cx=c_pps
 a=AfN7/Ok6k8XGzOShvHwTGQ==:117 a=AfN7/Ok6k8XGzOShvHwTGQ==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=V8glGbnc2Ofi9Qvn3v5h:22 a=VnNF1IyMAAAA:8 a=6wkHVNdGp-qhxkO0OmwA:9
X-Proofpoint-GUID: i86INa-a967AFTsSWjSXWYIK-k9cgN7j
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 malwarescore=0 priorityscore=1501 spamscore=0
 lowpriorityscore=0 suspectscore=0 clxscore=1011 bulkscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160087
Received-SPF: pass client-ip=148.163.158.5; envelope-from=uverma@linux.ibm.com;
 helo=mx0b-001b2d01.pphosted.com
X-Spam_score_int: -26
X-Spam_score: -2.7
X-Spam_bar: --
X-Spam_report: (-2.7 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_DNSWL_LOW=-0.7,
 RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Remove the TARGET_PPC64 and CONFIG_KVM guards around fields of
CPUArchState and ppc_spr_t (cfar, reserve_val2, slb, ciabr_breakpoint,
dawr_watchpoint, tlb_dirty, kvm_sw_tlb, BHRB resources, one_reg_id) so
that the struct layout is same for both 32 and 64 bit ppc targets.

AI-used-for: code
Signed-off-by: Utkarsh Verma <uverma@linux.ibm.com>
---
 target/ppc/cpu.h | 12 ------------
 1 file changed, 12 deletions(-)

diff --git a/target/ppc/cpu.h b/target/ppc/cpu.h
index 0f44096bad..74695d1c66 100644
--- a/target/ppc/cpu.h
+++ b/target/ppc/cpu.h
@@ -324,14 +324,12 @@ struct ppc_spr_t {
     void (*hea_write)(DisasContext *ctx, int spr_num, int gpr_num);
 # endif
 #endif
-#ifdef CONFIG_KVM
     /*
      * We (ab)use the fact that all the SPRs will have ids for the
      * ONE_REG interface will have KVM_REG_PPC to use 0 as meaning,
      * don't sync this
      */
     uint64_t one_reg_id;
-#endif
 };
 
 /* VSX/Altivec registers (128 bits) */
@@ -1286,9 +1284,7 @@ struct CPUArchState {
     target_ulong lr;
     target_ulong ctr;
     uint32_t crf[8];       /* condition register */
-#if defined(TARGET_PPC64)
     target_ulong cfar;
-#endif
     target_ulong xer;      /* XER (with SO, OV, CA split out) */
     target_ulong so;
     target_ulong ov;
@@ -1299,9 +1295,7 @@ struct CPUArchState {
     target_ulong reserve_addr;   /* Reservation address */
     target_ulong reserve_length; /* Reservation larx op size (bytes) */
     target_ulong reserve_val;    /* Reservation value */
-#if defined(TARGET_PPC64)
     target_ulong reserve_val2;
-#endif
 
     /* These are used in supervisor mode only */
     target_ulong msr;      /* machine state register */
@@ -1320,11 +1314,9 @@ struct CPUArchState {
 
 #if !defined(CONFIG_USER_ONLY)
     /* MMU context, only relevant for full system emulation */
-#if defined(TARGET_PPC64)
     ppc_slb_t slb[MAX_SLB_ENTRIES]; /* PowerPC 64 SLB area */
     struct CPUBreakpoint *ciabr_breakpoint;
     struct CPUWatchpoint *dawr_watchpoint[2];
-#endif
     target_ulong sr[32];   /* segment registers */
     uint32_t nb_BATs;      /* number of BATs */
     target_ulong DBAT[2][8];
@@ -1337,10 +1329,8 @@ struct CPUArchState {
     int nb_pids;     /* Number of available PID registers */
     int tlb_type;    /* Type of TLB we're dealing with */
     ppc_tlb_t tlb;   /* TLB is optional. Allocate them only if needed */
-#ifdef CONFIG_KVM
     bool tlb_dirty;  /* Set to non-zero when modifying TLB */
     bool kvm_sw_tlb; /* non-zero if KVM SW TLB API is active */
-#endif /* CONFIG_KVM */
     uint32_t tlb_need_flush; /* Delayed flush needed */
 #define TLB_NEED_LOCAL_FLUSH   0x1
 #define TLB_NEED_GLOBAL_FLUSH  0x2
@@ -1373,7 +1363,6 @@ struct CPUArchState {
     int dcache_line_size;
     int icache_line_size;
 
-#ifdef TARGET_PPC64
     /* Branch History Rolling Buffer (BHRB) resources */
     target_ulong bhrb_num_entries;
     intptr_t     bhrb_base;
@@ -1381,7 +1370,6 @@ struct CPUArchState {
     target_ulong bhrb_offset;
     target_ulong bhrb_offset_mask;
     uint64_t bhrb[BHRB_MAX_NUM_ENTRIES];
-#endif
 
     /* These resources are used during exception processing */
     /* CPU model definition */
-- 
2.55.0


