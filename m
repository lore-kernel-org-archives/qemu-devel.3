Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4571B606A31D
	for <qemu-devel@archiver.kernel.org>; Mon,  7 Dec 2026 11:00:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Naai51eX;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=a/sZHtq6
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xaWRW-0001y7-Kl; Mon, 07 Dec 2026 05:59:38 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xaWRL-0001rP-Fe
 for qemu-devel@nongnu.org; Mon, 07 Dec 2026 05:59:27 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xaWRK-0006oE-0a
 for qemu-devel@nongnu.org; Mon, 07 Dec 2026 05:59:27 -0500
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B7AQEvm4162556
 for <qemu-devel@nongnu.org>; Mon, 7 Dec 2026 10:59:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 2dx3gpr00hcMq6ohJ8h2Ww4CXKnn6VhXtKDu0ydxHGw=; b=Naai51eXzSinop2P
 +JGRsQm+K+DNP4aKzfZQNN06vHkM9Zgo0q6ayojI5rYf1Ef4Uo6ljU9tPfK8Bi7G
 0+SgANpjqHioAN2BSVrB20GjeiD/0wPJGHu4CBVQYqunorUehh1cJmKhEm//sE6W
 QDZSeu78oxX6DfvDDLqu1vawzdIryBuN7cK9Ce3+EygJMvyHLngtjxnMc5uFXmJF
 EYmnOGfssD1kpSA4h5lWXmB4MA6Zuztus8VWyaA9pCzw5VFFLsqnPvpH46e88+Tc
 7ckWZ3Qn89jRN1DHPI4QdOFDugMVPLsbtt/u/DowiqXySf6FKtYmtNMHm5iHbdLP
 n2qR0Q==
Received: from mail-ua1-f70.google.com (mail-ua1-f70.google.com
 [209.85.222.70])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdtqt064r-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Mon, 07 Dec 2026 10:59:24 +0000 (GMT)
Received: by mail-ua1-f70.google.com with SMTP id
 a1e0cc1a2514c-99e6e78e025so1868719241.0
 for <qemu-devel@nongnu.org>; Mon, 07 Dec 2026 02:59:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796641163; x=1797245963; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=2dx3gpr00hcMq6ohJ8h2Ww4CXKnn6VhXtKDu0ydxHGw=;
 b=a/sZHtq6xQZn2gSRCFKrfZoJXNdpK+raE3jpSFn8Zw9zEEpjUL6TPtd3T2rvz0MZHd
 peOiYS0NZhpYgr+eiRqGDTf8GXQwGREhMXCW9YhZgsvR6n9s9iJX5tRenL9KpKtziVg8
 V3d0UQW+asE+Y//+lNTCuTKvsXmUqDnzVSUtUxi0qwhoNF5wL5K2Oc6JaI3dhW6TM6Rw
 /1hGCT5cHheULdpehDgIlwHd57o9XW5LiT/3XftNkLphBUkEw6mJIIGNDYZM4UjAur8o
 +rHgpWErGc+fb54663s/iowezwA8G/jssZz8ap+fGYgZ0Ndaep3BrBKqK8qeV0QH+koi
 GVSA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796641163; x=1797245963;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=2dx3gpr00hcMq6ohJ8h2Ww4CXKnn6VhXtKDu0ydxHGw=;
 b=HmuZ6BKtUwa+Eh+A2ZKimPhGOy9l/kj0XOUn7NQ452Qx+eVhRQHM1s7cdD4kERy7mm
 v2TfqIjkaNDrcpoMtgeD6tV6jp4g4jMtlHChJ0aKn2eQ340zOExR6EwnCTN8+o1uppIg
 Civ91lpRKqrvA+zc1CzWVL5jxsZBHzQKZjDSY4EPkdn3RAAiyy3ZuJ1zpQoSWcqv9Kfa
 aDywWUaFhhfnpocDXRTfTOz58+X156XA5dTH8667gq/XpY5c6giQrt98znsnOsToXtwt
 helQLsOuLbVbhubN8wcGz3N08cao8jrADXmlpRXWVQR82QSqhTFVx0h7jex7hoPJ62E+
 zKKg==
X-Gm-Message-State: AB4q+uG+w9Aqi9CeMJeuLOfCU11RaDk4zDHUVUAP1MXApRgrLp3fMQU7
 M9iofgAwPaLJPSqrU3pMeXxYAvfwGwFF2nNkxAoql3f/BloGvDHkfwyH0zeIljqUz8HDNui5KfE
 gpEDXBKHiHd71cs5+oY07yqCY6uamjeuhlQN/oQ9vrv3cKl8XDtW5qwcJjj0twyGi0Q==
X-Gm-Gg: AZFdTZfk5GEEod1sQCisz9agNy9RxcX5uLzIshkOpWaDCFDsv7/b/BXaAYNemRUs8pK
 c4A7eijWWgXNnon268jNJNWIlxtnHAxNSSG86zGgYSXAg3Y+M4BRYSJHXtcdHNSHAwIXB7iXIHD
 7w5HqIuuFKcbaQevUYGUHgFvC9QZZzcKiDSLXruSRXuvxoQ3IOJ0DMlsc5bLnh+TktuAcQDte0N
 tGe+EcHVh9FyvCRcUCW59AMQk5VIJf7cdRNNTJ+tR2MF8mvcdk6HFiKgAw+Ik5y1r6hkRTnp0a0
 Nb6Mvjzu+czb5FzbtTMvV2XEy38d/Eso7JppXF8jc2wVhocv3Qct2bVjj28O2+B7dN3ib1XvuK0
 /TsRYYQp3EsMA96HN2S/lTkYjqWVdFP9e05NYW4paf8iD3Lg1m0X+FZTUHIbatMdJ/GYT9Hr5Td
 QCwoOWUrCz5cyN+Q==
X-Received: by 2002:a05:6102:1490:b0:7db:21f1:67c7 with SMTP id
 ada2fe7eead31-7db21f17201mr1500215137.36.1796641163555; 
 Mon, 07 Dec 2026 02:59:23 -0800 (PST)
X-Received: by 2002:a05:6102:1490:b0:7db:21f1:67c7 with SMTP id
 ada2fe7eead31-7db21f17201mr1500207137.36.1796641163108; 
 Mon, 07 Dec 2026 02:59:23 -0800 (PST)
Received: from localhost.localdomain (pmd666.hd.free.fr. [82.67.153.177])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d17302edc3sm22636929f8f.32.2026.12.07.02.59.22
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Mon, 07 Dec 2026 02:59:22 -0800 (PST)
From: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
To: qemu-devel@nongnu.org
Cc: qemu-arm@nongnu.org, Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>, 
 =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Peter Maydell <peter.maydell@linaro.org>
Subject: [PATCH 6/6] target/arm: Use CLAMP() in saturation and scalbn helpers
Date: Mon,  7 Dec 2026 11:58:36 +0100
Message-ID: <20261207105836.99185-7-philmd@oss.qualcomm.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261207105836.99185-1-philmd@oss.qualcomm.com>
References: <20261207105836.99185-1-philmd@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAzMyBTYWx0ZWRfX5jFV6hhJGPeG
 ETpo8ZxlYPuUTpxTn6NMwIu+aB0oQOZ5PajWChO6W4lWBYPdpOpg2ACf7galvfdkG1cDBaTkbr4
 dQnMwNfcDQeU/CsCymXwKP8yvgYFMBs=
X-Proofpoint-GUID: 0fkOo5Gjlruk1r9Xa1zEosmcYDjUEuZ0
X-Proofpoint-ORIG-GUID: 0fkOo5Gjlruk1r9Xa1zEosmcYDjUEuZ0
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAzMyBTYWx0ZWRfX5ULqLC0Cjd+x
 Y7+z2tV9HK/Jt2q2nzuuvPnvcf//M/a8QlQGyHBvOfGXeQggGoDtQHTIK1oiJpbtc2XZ/3f1QUk
 Pv2NvcaompHLGl+tdv6B9sqnmpQIWvBneyRyj/jCzTVGXYdwCDpzQtl9f6zIE5Sl0oo2c2sPRYZ
 l3Macx0l9JlUVk+lrkQTpRPbKI5kpLKT305FclSnZVYNOAxilGO3Q6GA40BTE3IC3idKXAw3gH0
 E91DM2jhX9JmPyiKk4ODAUwN8LAWcTdzOtTPTZ5UIja3yRdzTVRexaFLma9+Bo8I9wBYfmk1apa
 kyjw5lOkVtb/9dfEjbmMImM1BjntTvXorSAE1LL2m8WWwt+5EmMLcFS395mgbVldF8Bj/oK9iM4
 Z7AKWbg3uqRjTR4S2+9SMWw9gUhxCZA5CJ7YHchkz2YU8sKY/uVVedK+R0YvFFZJcwdSkIk2SaS
 M+vHQ+Taf1WHQ4t8pmg==
X-Authority-Analysis: v=2.4 cv=OdoNnRTY c=1 sm=1 tr=0 ts=6b16918c cx=c_pps
 a=R6oCqFB+Yf/t2GF8e0/dFg==:117 a=nz36NW0qrpeEijYxj/H2Ew==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=eID-cXh5yRvUL0MM_gAA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=TD8TdBvy0hsOASGTdmB-:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 phishscore=0 lowpriorityscore=0 suspectscore=0 clxscore=1015
 spamscore=0 priorityscore=1501 bulkscore=0 impostorscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070033
Received-SPF: pass client-ip=205.220.180.131;
 envelope-from=philmd@oss.qualcomm.com; helo=mx0b-0031df01.pphosted.com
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

The following macro calls are exactly equivalent to GLib
CLAMP() macro when low <= high, and for no other bounds:

  - MIN(MAX(x, low), high)
  - MAX(MIN(x, high), low)

Here this is the case because the do_ssat_*() operands are
signed in all callers. Prefer CLAMP for clarity. Convert using
the following coccinelle spatch script:

    @@
    expression v, low, high;
    @@
    (
    - MIN(MAX(v, low), high)
    + CLAMP(v, low, high)
    |
    - MAX(MIN(v, high), low)
    + CLAMP(v, low, high)
    )

Signed-off-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
---
 target/arm/tcg/vec_internal.h | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/target/arm/tcg/vec_internal.h b/target/arm/tcg/vec_internal.h
index 6d9d7c35efa0..ba51f83ed560 100644
--- a/target/arm/tcg/vec_internal.h
+++ b/target/arm/tcg/vec_internal.h
@@ -256,12 +256,12 @@ int16_t do_sqrdmlah_h(int16_t, int16_t, int16_t, bool, bool, uint32_t *);
 int32_t do_sqrdmlah_s(int32_t, int32_t, int32_t, bool, bool, uint32_t *);
 int64_t do_sqrdmlah_d(int64_t, int64_t, int64_t, bool, bool);
 
-#define do_ssat_b(val)  MIN(MAX(val, INT8_MIN), INT8_MAX)
-#define do_ssat_h(val)  MIN(MAX(val, INT16_MIN), INT16_MAX)
-#define do_ssat_s(val)  MIN(MAX(val, INT32_MIN), INT32_MAX)
-#define do_usat_b(val)  MIN(MAX(val, 0), UINT8_MAX)
-#define do_usat_h(val)  MIN(MAX(val, 0), UINT16_MAX)
-#define do_usat_s(val)  MIN(MAX(val, 0), UINT32_MAX)
+#define do_ssat_b(val)  CLAMP(val, INT8_MIN, INT8_MAX)
+#define do_ssat_h(val)  CLAMP(val, INT16_MIN, INT16_MAX)
+#define do_ssat_s(val)  CLAMP(val, INT32_MIN, INT32_MAX)
+#define do_usat_b(val)  CLAMP(val, 0, UINT8_MAX)
+#define do_usat_h(val)  CLAMP(val, 0, UINT16_MAX)
+#define do_usat_s(val)  CLAMP(val, 0, UINT32_MAX)
 
 static inline uint64_t do_urshr(uint64_t x, unsigned sh)
 {
@@ -380,7 +380,7 @@ float64 float64_famin(float64, float64, float_status *);
 
 static inline float64 scalbn_d(float64 a, int64_t b, float_status *s)
 {
-    int b_int = MIN(MAX(b, INT_MIN), INT_MAX);
+    int b_int = CLAMP(b, INT_MIN, INT_MAX);
     return float64_scalbn(a, b_int, s);
 }
 
-- 
2.55.0


