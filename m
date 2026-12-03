Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C17BA606A322
	for <qemu-devel@archiver.kernel.org>; Thu,  3 Dec 2026 07:24:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=egnwUHdy;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=F/TCj0t/
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZ19y-0003nH-N5; Thu, 03 Dec 2026 02:23:19 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xZ19l-0003m6-0u
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 02:23:06 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xZ19j-0003Jm-DD
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 02:23:04 -0500
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B36k8WA3897318
 for <qemu-devel@nongnu.org>; Thu, 3 Dec 2026 07:23:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 YC8y08g4isdDnbigDNoyOH0DuW+i9XKbAHzHwfosriQ=; b=egnwUHdyJgIiVEIR
 4UYL5FtpizWrxUyqDxEn0D4Yo8uGfUJ28cnZdVaTi6MggBBLDEiPqiGKEfvbFU0M
 Cv+r6Otza7bSQpKV2dFP7EGng4a/JXw31198Uh4EE2AxOunk6BRqXZYwCDFS8CgQ
 1Xw16he/sOepwBLtwMx7wR7LmQt9Qe2dHSx9TWzewi5ggqpNk3FEcGYEa7Iovifc
 f6u+UTWzjjEsHD6BAurNAsQlZQ9Cq6iRfNRLZ2p4zbAYN9jNbswhJt7iDZpI16uc
 h/1gbkJdWWuhVIKHR/ugy6JEjzoZexVGkomalZfHVgE3fP1DZGOyRY6pZq44Q1LP
 CJHCYA==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com
 [209.85.222.197])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4janr73jy8-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Thu, 03 Dec 2026 07:23:02 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id
 af79cd13be357-94975041698so177630585a.0
 for <qemu-devel@nongnu.org>; Wed, 02 Dec 2026 23:23:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796282581; x=1796887381; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=YC8y08g4isdDnbigDNoyOH0DuW+i9XKbAHzHwfosriQ=;
 b=F/TCj0t/gII7ErtvVeTpEmtYKnin8HL0n+Gv48d5pcLu94Ju0Az8V0OqIY5sGg8eB1
 I3XJyFpxN5Ap7Ml3epCVEYoSY1lQq3nRtEZ7viiW0RLiqRJlPLf45FgsGAoTUVqPI3by
 0g895qXl7iPJZiACiqvew/obx4LpkkfkoF83BV/9WmSAJtK7ElxjoK2GzIWYT6tfkpcA
 piiGh+8uhueoYlqwBW6ZodRoEOhiXqqh0mBM1vDAF04P5hwd4PrMJJ51m9RiiANwFXHH
 J8swHTLEbTAeMMpW8O6BMS50SDwIGwUfEBomm+USREJoVVSedq78GjsZEOvEA0xX4VXO
 ZJJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796282581; x=1796887381;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=YC8y08g4isdDnbigDNoyOH0DuW+i9XKbAHzHwfosriQ=;
 b=r9kaJXXXuNQE7vMtp02SIJcfX/Fq5EeMBeNKXfuTeC1vHvpFIzLo3KgfhvhzYUrAxq
 GePfwsYWxP+/t62AMsP8KALZBEEX3EAEnLbnTUW2uiI6BXD3Qm5KP30+Lue4HeAXelA+
 60Jp3gWkyibNnVmJ2dzf3MU8gb81Yl36AYooebigTihAjM1Tc54xFzFMhK7MDcPKgC5b
 Y3AlCkfon7e7nUHKumuhBEW6oD+FEaA4IOGhaD1io55IY/GhTw2G5QvpxhcPHYLt0zBx
 Yuxf256KEX1aIExYcP4SoBiegg04BamWfFMdSw6rcnnXZ7oSYFamzcn4k7PTFxFAzwqH
 Xs5Q==
X-Gm-Message-State: APuU4Z+NnqlAUAZtRj55RCSw/xjjSv3UD1O75chgDsET8U0HO3tIJ+4N
 VF3xL/ZIT50wAjvHH+I9zonQ3vY47sa1CuknmaWPm1HcIPqNeNim4UIs4hKRDN0CuHQsubijpRn
 lM479BH2B7JABQM7gKzAFBNZ3sJEEZ3P5FrDL3x45WUnHqepEU/e/U239ked4HT/Hfg==
X-Gm-Gg: AZFdTZdPkJTO3LGecKIIwU2UdbmJ2Gu8SCUOwVqJd0tQceczUbXLHm9TIH2C3Xz1lWY
 D32MYKdQAUiWiWNohtx0GOKDABNCjzUl1lPkKABDHXwHMw0dTPUt+wBmCzKyMHmF3Cb4N8CLeh0
 jUNO5Zkb10zI9QaJvSU02UZ9aw0BlNh48PQk0R5gpYvEvukiQd06/9ReQ4Y+dn2Kpqbs9Hc4sFK
 bxRxLn6VHv0FgAjOeeNqlPXFLc7btKAp3pkFwmjS9yhqn2qGJeBEIZg8sXQTkeO0ynZczxWhYTO
 kzOstrPV7yRetHiyyrPDNjB+QPPmZ1rPtw3Q9mNdspTIeXwbUkERwpWi2RDv5xxp9XW1bvy9MvT
 cGDIdSScQ5SQfhqMXexlHEKEGbHxHOL3w46IY6x9pNzXTVXvoDiDlog3o/0fqDmEsU/7XK0Mf8l
 YJPrwMtQBWrIQQ8A==
X-Received: by 2002:a05:620a:4454:b0:93e:64ac:5dfd with SMTP id
 af79cd13be357-94a721861b4mr234893585a.3.1796282581400; 
 Wed, 02 Dec 2026 23:23:01 -0800 (PST)
X-Received: by 2002:a05:620a:4454:b0:93e:64ac:5dfd with SMTP id
 af79cd13be357-94a721861b4mr234890285a.3.1796282580910; 
 Wed, 02 Dec 2026 23:23:00 -0800 (PST)
Received: from localhost.localdomain (pmd666.hd.free.fr. [82.67.153.177])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bbdff50723sm77712075e9.0.2026.12.02.23.22.59
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Wed, 02 Dec 2026 23:23:00 -0800 (PST)
From: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
To: qemu-devel@nongnu.org
Cc: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Richard Henderson <richard.henderson@linaro.org>
Subject: [PATCH RISU v2 1/2] configure: Prefer cc over gcc when no compiler is
 set
Date: Thu,  3 Dec 2026 08:22:50 +0100
Message-ID: <20261203072251.54207-2-philmd@oss.qualcomm.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261203072251.54207-1-philmd@oss.qualcomm.com>
References: <20261203072251.54207-1-philmd@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDAyOSBTYWx0ZWRfX4sGB/4XHUHTL
 iPb/89zAZ6Bsjlil3r0e6yjYuiwwKDaNPxc11NlFJIBoOF6hfUaX3cJ81/RH6yZ9I2L8/Fjpzfs
 dKERnz3lGfi2oMPcW/APqbBYFAdGO6M=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDAyOSBTYWx0ZWRfX50+pYT4ai6BZ
 ZaGZioHumPC5BMdTgpku1LbdjBtSfAPTe1gCKbOBiYJEhKNaa4AlS44VJzaYMShyNiSuszHXNuM
 BKULzZ/f8dFjkNVjcP7Jpo03QF8pE7beN07aTAfCEIYQZdGYLXaPuoYhn6wK87D4aLTQ8WbYvZQ
 HpbBt8UDOXYQyrY47NmFT1JdRsuYnRn9f+yWcaTIRHnqLOWCendlb/Q6LUcJ5CUc9nwoyRmZVfo
 V1hmuGRxxGB2lvGJhOgqEpyEMwFWhAsiv5uXWz4ERsNT94LrCDFuxqWScRc3oOAq6R53CwiBKj7
 +nHWtAEfqQcvhFo4DG85txq2nqhZO+x515S7HDlV3lyNQz1dIT2diEzgKF4NyPha3Sr9ubOlg2a
 d1wOmBvj0pSZ0UDnJWbiZld6TZuuVudzZmyZ/G+wlEL5Xs7OBi9ZxpPKVuBACgiv4X5/UuN25M+
 DtdRlgpF37jbPtYUSmA==
X-Proofpoint-ORIG-GUID: 0AXl2D6CKe-oazPAwOm9HrseQl3Clwkn
X-Proofpoint-GUID: 0AXl2D6CKe-oazPAwOm9HrseQl3Clwkn
X-Authority-Analysis: v=2.4 cv=fYY4WEQF c=1 sm=1 tr=0 ts=6b1118d6 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=nz36NW0qrpeEijYxj/H2Ew==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=KKAkSRfTAAAA:8 a=EUspDBNiAAAA:8 a=iobKYUrYLF6Q9xxXqysA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=IoWCM6iH3mJn3m4BftBB:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_02,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 impostorscore=0 bulkscore=0 malwarescore=0 lowpriorityscore=0
 priorityscore=1501 suspectscore=0 spamscore=0 adultscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030029
Received-SPF: pass client-ip=205.220.180.131;
 envelope-from=philmd@oss.qualcomm.com; helo=mx0b-0031df01.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Use the system compiler (cc) when neither CC nor CROSS_PREFIX
is set, instead of gcc. OpenBSD has no gcc. Builds with CC or
CROSS_PREFIX set are unchanged.

Suggested-by: Richard Henderson <richard.henderson@linaro.org>
Signed-off-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
---
 configure | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/configure b/configure
index 39275a2..6ba8f45 100755
--- a/configure
+++ b/configure
@@ -171,7 +171,15 @@ for opt do
   esac
 done
 
-CC="${CC-${CROSS_PREFIX}gcc}"
+# Preferred compiler:
+#  ${CC} (if set)
+#  ${CROSS_PREFIX}gcc (if cross prefix specified)
+#  system compiler
+if test -z "${CC}${CROSS_PREFIX}"; then
+    CC="cc"
+else
+    CC="${CC-${CROSS_PREFIX}gcc}"
+fi
 AS="${AS-${CROSS_PREFIX}as}"
 LD="${LD-${CROSS_PREFIX}ld}"
 OBJCOPY="${OBJCOPY-${CROSS_PREFIX}objcopy}"
-- 
2.55.0


