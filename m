Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1960606A320
	for <qemu-devel@archiver.kernel.org>; Wed, 16 Dec 2026 14:34:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bowPOFfX;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HDtkNNRr
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdq4w-0005QB-Oj; Wed, 16 Dec 2026 09:34:02 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xdq4W-0005OF-Ku
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 09:33:39 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xdq4S-0001nO-8D
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 09:33:36 -0500
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BGBb3bj102213
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 14:33:30 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:date:from:message-id:mime-version
 :subject:to; s=qcppdkim1; bh=LuXMY+NvFnEW4QMnRfZmcCvB+/EfxqNV0bb
 49pOAjY0=; b=bowPOFfXS+K2iGb4C++887Gs8g+dwIvfnad29YKvjElNCeUuZ4Y
 GU+MpH50sMgCHtKqc3AX7WjXdB5d4ddMxww87P4u268N4bGXqhZ7rKeUrBB1tjiE
 4hi2LEMX/oNxQUDNxSPbTs/RDDmIyyKXY4eq2hixBSfqdKCFLYbadmqgSky8UDPI
 RGqrG/zhIZm1x0LR+zDc5xFZXEzD0pA+e8iOh16NvsjzxMCA0pVgYJIYBUJCqIjF
 DR5iNzW7hpLVGnlNy8+B0Snop8qIFI9T4ZTvDukg3EZJnV5nWsH62OcWN9dr+cXw
 LqviEA1XzGUM/1bhoUjtPiLreBJny2g900w==
Received: from mail-qv1-f70.google.com (mail-qv1-f70.google.com
 [209.85.219.70])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkscsru67-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 14:33:30 +0000 (GMT)
Received: by mail-qv1-f70.google.com with SMTP id
 6a1803df08f44-921d9a3a6edso34860316d6.1
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 06:33:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797431609; x=1798036409; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=LuXMY+NvFnEW4QMnRfZmcCvB+/EfxqNV0bb49pOAjY0=;
 b=HDtkNNRrnM2gs1nijPXHnRdxVPxaFfBMcavntCKKJGqxL/rIgw97IUDC3za9DLnP3R
 PghxQC26N1bXqOIscRlTmfAAnmaR9R0bPmS04wezjUcRwkLlmMVqwIf1iUiuYDm/OlQz
 od9/HSnJ+OQ722IuODmEvYsbhWyR8cqhzU3olbzRIo9FxXRSLlL9XYcp/1bO66HldeKi
 J8nAgojeZUy9pY3wLv1CrE1mpG1IFQdMKQKLmXoobNyUO/12dax2Ztf98/BWwQyntHdj
 J621/OfZmBWcDI0sdV46BoujebLzslxndWVWye7psNbYt2atDFABuubyWdTDARxIMZMI
 b00w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797431609; x=1798036409;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=LuXMY+NvFnEW4QMnRfZmcCvB+/EfxqNV0bb49pOAjY0=;
 b=yk0x4IxzRWcWcLdT6EcgTg2m/ik+jPgOP5m9Q7WL8EHX9ogX8Y7SW9Ril/Y0PNkYNz
 7QFRyfaDi022W2VGBPdB1vNxtEe2w7qIwtfKfsnHUeXzCvlQ6yq7jtwv4rUnVAggOJLK
 y0LWrbuEC6oBOasgVe/5jkIeRskbQjW9Q0/t1d2Mk6KvqU6X02PJQTkiB74ece25QwTe
 SRPSp1QpLGz/s/7zD88maC9T5sZ/zZ7eQdKoYXmQsYGwDibz9nlVIRLeNpLng2iEAHSW
 IrFtNyDUsoIDD/CXS94vFaRM/9mOMjAv42W4nWHqA1494bEYgye/44yB1kA9ToXeCy4i
 7t+Q==
X-Gm-Message-State: AB4q+uFBtjjdmenkJUqEHChhpPsxLC4moLq60cKBvfM62NwgtR+YW0xP
 7CwXySYCQRGjb7Wm2vSXGTovDbB2W5NKpPRpi1lWC8ADrBNXDeIjAISPo5xp2zmLRK0H87jZPgW
 cJHFTO1HJH6WzZ6uReZQ7aPOTmgHPIzFL8GCI4bIhIjmbHt26UD3JSkiUR1Klg1N8TA==
X-Gm-Gg: AZFdTZcjWwywDa4ayG3+hsGzTrSSdVyW1YRQYmbUp1Psi9HQx+w/jQVR+Xjjxk9AX2y
 FkE+x+a1iSZF/r4g5UMVri+b+GB5y7yz9EjfrjaAK+b5e0cB9/gaXtjaQtB77Y4wnLw1tnA3pZB
 RQqMv0XKGg5m72Iq57RDpawVRCIqdHl/TezpPbHIEZzNYHxIkcvAXWYmeSnO2IjT/D6Y4Ocjkmi
 +wir34zDBnjPcXAYmeXCB65SOi8WLw7pTRLKSMn8HewJhUtVgSLY9avF013p4E3jCDWItpnv6t8
 Ju8FwsCNxozF0YK71xZDiGqLuNpirBI1eVsUp5F7VyGTcsb+tsRjHuswTUyo42YeR1hMepbpfZD
 zD7PHQx238kk8THvE5mX0w7ZzY6Kz4Q3ZUeYcy+gSlsKxfYyloViW3GSTgAwtGaxm/+5ROQp8MJ
 D4Gek/hOSVRgu/MfbzqGBhjcpvCuCplLc73MKo9I2r1oA52ROIdcu6
X-Received: by 2002:a05:6214:61cd:10b0:921:e0c2:7d51 with SMTP id
 6a1803df08f44-924368538a5mr37505866d6.56.1797431609269; 
 Wed, 16 Dec 2026 06:33:29 -0800 (PST)
X-Received: by 2002:a05:6214:61cd:10b0:921:e0c2:7d51 with SMTP id
 6a1803df08f44-924368538a5mr37505226d6.56.1797431608640; 
 Wed, 16 Dec 2026 06:33:28 -0800 (PST)
Received: from QCOM-UWl2o8bcGT.qualcomm.com (189-68-253-95.dsl.telesp.net.br.
 [189.68.253.95]) by smtp.gmail.com with ESMTPSA id
 6a1803df08f44-924358467bbsm19665916d6.39.2026.12.16.06.33.26
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 06:33:28 -0800 (PST)
From: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
To: qemu-devel@nongnu.org
Cc: qemu-riscv@nongnu.org, alistair.francis@wdc.com, liwei1518@gmail.com,
 zhiwei_liu@linux.alibaba.com, chao.liu@processmission.com,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 Palmer Dabbelt <palmer@dabbelt.com>
Subject: [PATCH] target/riscv: fix sstatus r/w mask
Date: Wed, 16 Dec 2026 11:33:23 -0300
Message-ID: <20261216143323.11367-1-daniel.barboza@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=K4+3jCWI c=1 sm=1 tr=0 ts=6b22a13a cx=c_pps
 a=oc9J++0uMp73DTRD5QyR2A==:117 a=NtVUOMCVa3bbQ7DgozQNHA==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=EUspDBNiAAAA:8
 a=FNUSB4Eeh7WINj67UZQA:9 a=iYH6xdkBrDN1Jqds4HTS:22
X-Proofpoint-GUID: bddrzReHtFfhhxeo2a2YCy6g1PZiQH4g
X-Proofpoint-ORIG-GUID: bddrzReHtFfhhxeo2a2YCy6g1PZiQH4g
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA1NyBTYWx0ZWRfXxFKnlG06/SMh
 lPrXPAnxMGpp8DSeGasBUy6TX2GLN0FfBnSDd2wtcQxv21pobs6anKXXH7otUf5TVdpBRbzKJn3
 Z5qMin41p2fdHScHJ5T2jLfDsBwgKZtyPam4dnW1SUCtjVMGwk5Zit+sIk8Edl4tGZs1b0JErZu
 GUuvfzP8J2u5sVaOV5AoJtISC7sEKP8mY/i06+AjU7HYEgAHM1wUgpdNSSen/NJDFJFLsSjeLcN
 IBdjmswOaZwEi8L3sDfkBcojtTactYvRU7x0xM7ylMFR3DC3qbpXHQFgL0USGlXz3GQRZDD7sd6
 jtHzHnDuPF1YrHtdv2nyDoAtdR5jcmQbhz4+kIuRQSkpgCnkfrC3Xez9aNOglyIyacgbY02dOm4
 0Zna2e8A+Sr5iLrGIKKErlQ42Ix8+EDWHvQCUqeyky9TBBiuom6dlMuYWWXrugqLmWKjgiZ3b59
 9fMLIkLkSe6DJDluoPw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA1NyBTYWx0ZWRfX9vC6KDyiqJQt
 ZznS/dxIsvKRhnBhnzl5cq8KPX4hARKD666Kt3yDeaXe5o1OelPW2+DFXkI1a1bNYUMbX1u5lrA
 BYMGxC1PZlBH9FQ72WPtZ7E58XLs9Zc=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 adultscore=0 suspectscore=0 phishscore=0 clxscore=1015
 bulkscore=0 malwarescore=0 lowpriorityscore=0 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160057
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
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

sstatus r/w mask is using a deprecated layout.  Starting in priv ver
1.12:

- Bit 0 (STATUS_UIE) is now WPRI;
- Bit 4 (SSTATUS_UPIE) is now WPRI;
- Bit 6 (STATUS_UBE) was introduced.

Since we support priv versions 1.10 and 1.11 we can't get rid of
sstatus_v1_10_mask.  Add a helper that fetches the right mask based on
the current running priv version.

Found while working in a vsstatus bug fix.

Signed-off-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
---

I was going to send this patch along with other Gitlab fixes.  Figured
it was simple enough to send it standalone.

 target/riscv/cpu_bits.h |  1 +
 target/riscv/tcg/csr.c  | 21 ++++++++++++++++++---
 2 files changed, 19 insertions(+), 3 deletions(-)

diff --git a/target/riscv/cpu_bits.h b/target/riscv/cpu_bits.h
index 1c3b500888..cd2d51da84 100644
--- a/target/riscv/cpu_bits.h
+++ b/target/riscv/cpu_bits.h
@@ -699,6 +699,7 @@ typedef enum {
 #define SSTATUS_MXR         0x00080000
 #define SSTATUS_SPELP       MSTATUS_SPELP   /* zicfilp */
 #define SSTATUS_SDT         MSTATUS_SDT
+#define SSTATUS_UBE         BIT(6) /* Added in priv-1.12 */
 
 #define SSTATUS64_UXL       0x0000000300000000ULL
 
diff --git a/target/riscv/tcg/csr.c b/target/riscv/tcg/csr.c
index 50fcba83d1..06b53bd5eb 100644
--- a/target/riscv/tcg/csr.c
+++ b/target/riscv/tcg/csr.c
@@ -1933,6 +1933,10 @@ static const target_ulong sstatus_v1_10_mask = SSTATUS_SIE | SSTATUS_SPIE |
     SSTATUS_UIE | SSTATUS_UPIE | SSTATUS_SPP | SSTATUS_FS | SSTATUS_XS |
     SSTATUS_SUM | SSTATUS_MXR | SSTATUS_VS;
 
+static const target_ulong sstatus_mask = SSTATUS_SIE | SSTATUS_SPIE |
+    SSTATUS_UBE | SSTATUS_SPP | SSTATUS_VS | SSTATUS_FS | SSTATUS_XS |
+    SSTATUS_SUM | SSTATUS_MXR;
+
 /*
  * Spec allows for bits 13:63 to be either read-only or writable.
  * So far we have interrupt LCOFIP in that region which is writable.
@@ -1972,6 +1976,15 @@ typedef enum {
     AIA_SSAIA,
 } AIAExt;
 
+static target_ulong riscv_sstatus_rw_mask(CPURISCVState *env)
+{
+    if (env->priv_ver <= PRIV_VERSION_1_11_0) {
+        return sstatus_v1_10_mask;
+    }
+
+    return sstatus_mask;
+}
+
 /*
  * This function can be extended later to configure mask for standard local
  * interrupt bits 14 and 15, once those get defined in the Priv Spec.
@@ -4378,8 +4391,9 @@ static RISCVException rmw_mviph(CPURISCVState *env, int csrno,
 static RISCVException read_sstatus_i128(CPURISCVState *env, int csrno,
                                         Int128 *val)
 {
-    uint64_t mask = sstatus_v1_10_mask;
+    uint64_t mask = riscv_sstatus_rw_mask(env);
     uint64_t sstatus;
+
     if (env->xl != MXL_RV32 || env->debugger) {
         mask |= SSTATUS64_UXL;
     }
@@ -4398,7 +4412,8 @@ static RISCVException read_sstatus_i128(CPURISCVState *env, int csrno,
 static RISCVException read_sstatus(CPURISCVState *env, int csrno,
                                    target_ulong *val)
 {
-    target_ulong mask = (sstatus_v1_10_mask);
+    target_ulong mask = riscv_sstatus_rw_mask(env);
+
     if (env->xl != MXL_RV32 || env->debugger) {
         mask |= SSTATUS64_UXL;
     }
@@ -4417,7 +4432,7 @@ static RISCVException read_sstatus(CPURISCVState *env, int csrno,
 static RISCVException write_sstatus(CPURISCVState *env, int csrno,
                                     target_ulong val, uintptr_t ra)
 {
-    target_ulong mask = (sstatus_v1_10_mask);
+    target_ulong mask = riscv_sstatus_rw_mask(env);
 
     if (env->xl != MXL_RV32 || env->debugger) {
         if ((val & SSTATUS64_UXL) != 0) {
-- 
2.43.0


