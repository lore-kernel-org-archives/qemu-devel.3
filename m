Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69025606A320
	for <qemu-devel@archiver.kernel.org>; Mon, 30 Nov 2026 21:54:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=U9zG7eWr;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=X8zB1gwo
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xY9KB-00082i-FM; Mon, 30 Nov 2026 16:54:15 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xY9K9-00082U-KC
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 16:54:13 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xY9K8-0000gQ-6d
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 16:54:13 -0500
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6AUKQMRR3467878
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 21:54:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 VcYmjF4F2vkyYRzyUd07VIE/fCUfY9eIZDEVVJ7lglE=; b=U9zG7eWrTNUc1yd8
 Spe1uB+ilmKq8pWa3WT7ID+TP4y9zLVtiFaeE8TzFw42Aqk8KUWzmmHLFBy+L/IP
 aZgX+SAs+pqUO21XYRgrYn+jh/Y8R2148nvQzJtlxr8YL06No7RlGiM0aMWAiwb0
 FcoohJQVwwONONJ5RLqlRFUuWaOUQPS64T1BbA9wq4a9ATB+1dW7saAzU6Pdwrh9
 VlykCmXv1Kb+bNrBUDaYfgw7zU5bpm7wYwET1vXxEaFd90KRoNP0PMoOSxQlsYXV
 B5k3XVYESa4eIUEuBg/xgikcjQN4PeCp3Vn1iV2Ww8otuiYxRRX9t9GSf7qMth/7
 MzFrLQ==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com
 [209.85.222.198])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9ffgrekh-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 21:54:10 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id
 af79cd13be357-93f32050e72so2370212385a.1
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 13:54:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796075650; x=1796680450; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=VcYmjF4F2vkyYRzyUd07VIE/fCUfY9eIZDEVVJ7lglE=;
 b=X8zB1gwoV7nQDFqwYOSp9dbTIVhfgOLsT6441WhvlYvGQJLiNllVMo9n64tcioPKRy
 rW3qk5UD9br3SwD6YiS/utOBeMyW7PTmBEmogvdVmyVljGhT3GonT+pEWpYOrNbQGMWs
 Afdik1uj8OV/PUQTElmk0WfpP1zLXC+RIeD5rHGPjJB2qMw+pb9kCzkDBbcD5sdXCxMP
 00HCeGEqUoWxHOm2u7X6ofXbC52dMsukvN1b/NJb4vCQtEhUr5IsXTu2u+E4g2i7qLzB
 iLwlqPMTe/Q9/h/IB0TirwPvtYmbDKlCHlmJBd2wONIPRpEmHeZxP/K0McI7HKGm00yj
 o6Ew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796075650; x=1796680450;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=VcYmjF4F2vkyYRzyUd07VIE/fCUfY9eIZDEVVJ7lglE=;
 b=jxVDBDgES/S7IWt7sT4lIuXsawSgKLilsPyi53mzx98ed74Q0aRsTCmIcsWRIwcV2/
 k54X+qvWCpjFbr51AiTV8l4pZ/3v9QbFf2NMDU2Q8KQyMtop0HHvNf7+SSvhops5gGQ8
 xIalNYTu0eztjAhEjJcWYd6seh/GNeq4Jf5a7yfviV1buX7ylrpHj59VDK01B7IfaWw6
 Awc+UAjhOoBwRA8x7gnOXV1Cg7WvmjrwVYSv7RdhsH02BDLL+jOAvyKAmc5OHl1zuxN5
 dIo82UHfJAt/Axte73RdUXX5ddUdQDN+k1psMZAqbBJidOEyn115rAs5aUWjBgNs3C66
 6Bww==
X-Gm-Message-State: APuU4Z+pChbik20cQpyDG9UE2hSH+/j1NSM/EZn415OLqQlYXjsxn5kR
 P9r6jySSozQucefWiNft6fcE/tQCwf3b2xH7tPxjxaTsrhzbdmeOuIf6303Cye/qSmnA7rQz0iq
 nRkRiXuq75kAwi9vLdCk8cdjDVudFU1TaPuAXSKVhiysyv2yeP6A0tBzEYZtYHv1Mqw==
X-Gm-Gg: AZFdTZfTy4nxjoGkS6t27Bxmrorj5wJF04ZrLADk/M2G/lHfsblb3WPti0q/qWE+RH0
 h/lhOhoYP8eOWVwjxa8iG8KqTU/eh2cH0+GdDqp6RZuX9nEBfEHqTHvGY72p6glPCitTUAquEPb
 b3jghXoA54BkxgtX6HeF6vZr1Bl3g9tayGQOXpe8TyghyvHRO+Qh2zgEEkwN7fihtds6Y7rkdCe
 nYaob02NSlqSd7A6RQJQDLVo7Rd3S7z6gig1X3jsIH4MR5stXelAkpOPfnkYmzZ1P8S77W8ns6n
 HzQcQZzRGmaLSGR6IueilFfgTmTr6Zhr0aRi4IY9TjnS+x2bmPaXRzIq+T6311tPzo9WBiJF8Ah
 Yxcu1GcdwaJc4+ChQ13/E5Eonw/YS21Vma+wgbzwaSrxqak2oRuDhIdZrKoERPqQ3vK4FNUiF8j
 HzsdPbhSX57RJoKPXOoz6zqEIHTOOOZlgMApM+Eazg
X-Received: by 2002:a05:620a:63ca:b0:93e:49eb:a274 with SMTP id
 af79cd13be357-949ba99caf9mr6125936285a.23.1796075650064; 
 Mon, 30 Nov 2026 13:54:10 -0800 (PST)
X-Received: by 2002:a05:620a:63ca:b0:93e:49eb:a274 with SMTP id
 af79cd13be357-949ba99caf9mr6125931285a.23.1796075649488; 
 Mon, 30 Nov 2026 13:54:09 -0800 (PST)
Received: from localhost.localdomain (alyon-655-1-564-32.w80-9.abo.wanadoo.fr.
 [80.9.105.32]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab6a67f204sm83829813f8f.21.2026.11.30.13.54.08
 for <qemu-devel@nongnu.org>
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Mon, 30 Nov 2026 13:54:08 -0800 (PST)
From: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
To: qemu-devel@nongnu.org
Subject: [PULL 01/11] hw/sd/sdcard: Fix incoming migration of SPI mode cards
Date: Mon, 30 Nov 2026 22:53:50 +0100
Message-ID: <20261130215401.90201-2-philmd@oss.qualcomm.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261130215401.90201-1-philmd@oss.qualcomm.com>
References: <20261130215401.90201-1-philmd@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA4OCBTYWx0ZWRfX73xBVrHWfu73
 omgOKKvx+lfHlglW4t4vZmTlwf/Mclj6iefhj9z40PIhUTkrQ8gpM9MH0g7AE/gvtjOfm7LVEa1
 kIymuV2ZDOMFA+kDbEVT1YITzrXi1u73kp9MUkGcWV4MLs2zgaX3XMr3JDvPIw+wXG7SFTlQ3jE
 2sINymDPG2ACqPQrucRsL9XLTZ0RDKO6BJ8UsVxduN7yVlU5KocUHlN3pwVcFICAgpIiNziBmQH
 e2VSyPO8ces1/nDvyuezZ49mSVY1arCxgsSNm+DZ5U5BvLs6g+coYA4tz15ipBLQmjYZTdwzDYe
 t7uGXrbRT7zHcJ2/XGyIttw+nzC3CWEqrhmKi0Y+ifUWGipQUL/9hyCgDMF8I9CWcZxq6XAulic
 BTfTySngsQasBEixcee1YbC+tn9lAEdC2xZ8rAM0z2jYpzP8ybchzwk9WMhg63rDj2Nid0OgidK
 tI3I0vYPi4+szmftiog==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA4OCBTYWx0ZWRfX97eSBz5egc1z
 fJkScZHSDS9in1wNwDIaT9Hn0ih3IIrdZRkC+EXDSuSSMfyZ86fpOPGXqE2N9rBh/617CEPVWpL
 jbmTV+fhGkc7Ril8MoioVjqTW6AcPJE=
X-Proofpoint-GUID: 5Yjhzo1NbQsG443yjMv5_ZdLBpwIpPQS
X-Authority-Analysis: v=2.4 cv=dvpOmFg4 c=1 sm=1 tr=0 ts=6b0df082 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=lZDquRDjqjh+6htrSBzAZQ==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=69wJf7TsAAAA:8 a=EUspDBNiAAAA:8 a=KKAkSRfTAAAA:8 a=OJEd5HcXf_zait6-lbMA:9
 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10 a=NFOGd7dJGGMPyQGDc5-O:22
 a=Fg1AiH1G6rFz08G2ETeA:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-ORIG-GUID: 5Yjhzo1NbQsG443yjMv5_ZdLBpwIpPQS
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_05,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 bulkscore=0 clxscore=1015 suspectscore=0
 adultscore=0 phishscore=0 priorityscore=1501 lowpriorityscore=0
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300088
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

sd_vmstate_pre_load() powers up the card when the OCR state is not
part of the migration stream. Since commit b66f73a0cb31, SPI mode
cards are already powered up at reset, so the incoming migration
of a machine with an SPI mode card aborts in sd_ocr_powerup():

  Assertion failed: (!FIELD_EX32(sd->ocr, OCR, CARD_POWER_UP)),
  function sd_ocr_powerup, file sd.c, line 409.

Only power up the card if it is not already powered up.

Cc: qemu-stable@nongnu.org
Fixes: b66f73a0cb31 ("hw/sd: Add SDHC support for SD card SPI-mode")
Signed-off-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
Reviewed-by: Peter Maydell <peter.maydell@linaro.org>
Message-ID: <20261123225349.54981-5-philmd@oss.qualcomm.com>
---
 hw/sd/sd.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/hw/sd/sd.c b/hw/sd/sd.c
index 81dd54beb90a..442a7491096a 100644
--- a/hw/sd/sd.c
+++ b/hw/sd/sd.c
@@ -1067,8 +1067,11 @@ static int sd_vmstate_pre_load(void *opaque)
     /* If the OCR state is not included (prior versions, or not
      * needed), then the OCR must be set as powered up. If the OCR state
      * is included, this will be replaced by the state restore.
+     * In SPI mode the card is already powered up after reset.
      */
-    sd_ocr_powerup(sd);
+    if (!FIELD_EX32(sd->ocr, OCR, CARD_POWER_UP)) {
+        sd_ocr_powerup(sd);
+    }
 
     return 0;
 }
-- 
2.55.0


