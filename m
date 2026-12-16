Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C249F606A324
	for <qemu-devel@archiver.kernel.org>; Wed, 16 Dec 2026 14:30:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cQ+wJBZ6;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OS7ItzP/
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdq19-000386-3o; Wed, 16 Dec 2026 09:30:07 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xdq0W-0002a8-Hh
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 09:29:35 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xdq0T-0002MT-2T
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 09:29:27 -0500
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BGBb7GL102314
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 14:29:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 0tMl0W1P1DGr6RTS7l2gBMu/ay2yUHudyWjMv07Qi6A=; b=cQ+wJBZ6Jo5V6kV0
 gY/72Doj3KBASh0xRcPkhXmt1r2AIhQBX447GKCawFLLVoeqKiiMq1+MAiZ3Dtss
 w8+md0VYs31KXevCwmXY5oXQBOUY+vmU3HKpzUjGecINM/mZxfvwIVfFn+bTcnQC
 wvrRGnTN/UMhTpAHEnNJ9bOKsjIg64ngLOd9EwTeJB+/b1a1mQGA62wkqr03gOrx
 geZ6OQvH0goYio+he3lOoKAgsUkx1EWOeZ1Nw78dsTIV9asrvpo475cjOpIjG1RS
 /esoX4YrfGy+g1JPT3I9OP57KS1ocbZ0Y586dlHakkR/KOToiQNtLu8jXcOQQlZx
 eLldfQ==
Received: from mail-vs1-f70.google.com (mail-vs1-f70.google.com
 [209.85.217.70])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkscsrtq2-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 14:29:18 +0000 (GMT)
Received: by mail-vs1-f70.google.com with SMTP id
 ada2fe7eead31-7d2e7fa9fbbso54993137.0
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 06:29:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797431358; x=1798036158; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=0tMl0W1P1DGr6RTS7l2gBMu/ay2yUHudyWjMv07Qi6A=;
 b=OS7ItzP/Ak55e7MHy1iirYfuJZ5lkx0b4Nt4Tq3tCh64xiyus/kkqrhlST6iQu3XCc
 Z6aBiB8+ChfkTEbT9Er/jBaIdoj7lp0zyxIqi9wefhDxc7PLAaLkn2XEh7WWfrqZsmIm
 xCu7YjkHfHBfZgdRhZeWI22Tjbbr0EJMx8odCQamiRpRMRQe578x5wt368a/gFEIYAbs
 U1r/c609nhTsKuabazMFQGfydmioYAK/Xo1wZIHtGC7gAE3NLaeycfA9QaUsth1rz4bR
 a/aJtpIADvCci3/6zEuPlkCOHO56oUlLx/sxugolc0F71S/Ac6szX0zD4Mp1UR8s7k/f
 a/gQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797431358; x=1798036158;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=0tMl0W1P1DGr6RTS7l2gBMu/ay2yUHudyWjMv07Qi6A=;
 b=gtN+TrbWkCrZclw77pVTLNGTLsRxo9z9ZPWhA1WH0GlittBmHArJDHccsYoZ3U3Off
 8RbSYTl1KJqWCztbRYbxYrn34Hoh2T8prQTJHgcW/1blMHXWZS95I/lErmMoxZ3DwMEJ
 RJf52E/zp/aPOots2QWLii0C1aF3yy8GcrI6AnGpnGizF6F2Zr3iNAENzygqBo3EC+Zw
 4St5eRqnADzImSWqxAU/xUOGxBBIODOJnvi7qBGYvBJgbSWv+4RK5uruSTVzp0n1YWt2
 +GEAWmgGFSHrPktBCx3LBVWNTf5EHzjNiWCbWzQ7KjUvTi5ZQ0JmIOxwKCNpC2O7Z3Fv
 veew==
X-Gm-Message-State: AB4q+uHED3QVHdXGKT7JpmaoF2JVEadk6YVWCKcGY+TbDmXjN5byLfk1
 RV7CBX9qZKIY0PQLKakbINyaeYTNChxQvA59drhWhypQaRGK4jVdznAEqlKscMeCigqiUbLl/JP
 WGzDECrzllBTqYo7tcYS2gXHQUTg2IVuzY8pf/l+vEk6rJNdVlNZXz1geO1bwyJTevule
X-Gm-Gg: AZFdTZf59sicRZUFELFCnIJLoyK2rTJDyVNhpdNdDwkfAex/Ejf3ATpbvUsmKTT2C5O
 wPW5joQxBUO2rZih2gA4xrwr5/h7Qyk/aSdtkYyk2EYuzZqBFwlwJyP7ToUAqf5WIu1CWJ+IEn6
 dBnKZnrMUV3+truUljNrce4loN+jseDkl5Xe51oWVOFNZPZVhl3Tdh2jI0x+r1e0Izj1vhjqWym
 RkpAEeNcLkR/JSdOrsXgL4BFOcCeuVz4aXUzcOqZwGNBJexRx2q7V0s5GhfGeOj4AoQWcOzr8mh
 5mlyweXkO//Iewhm7BoWFBA3bqJ9MYNRAj70sM9fgGFqaVlhqBZVX6gXt/ol08LLn8oV/h0wUvp
 Wgb+tP3EO3hQQ7HshNHbnpeck/jUIsG9NUcUhgbgNqBvexdnVhaDJQ6WI0v9TrKRTwIEk6hjauS
 cI2z0ZOOmsC5AHk9h/lyicWcg4
X-Received: by 2002:a05:6102:2c01:b0:7db:278e:4faf with SMTP id
 ada2fe7eead31-7dd5fb3a3fdmr79450137.17.1797431357844; 
 Wed, 16 Dec 2026 06:29:17 -0800 (PST)
X-Received: by 2002:a05:6102:2c01:b0:7db:278e:4faf with SMTP id
 ada2fe7eead31-7dd5fb3a3fdmr79442137.17.1797431357390; 
 Wed, 16 Dec 2026 06:29:17 -0800 (PST)
Received: from localhost.localdomain (pmd666.hd.free.fr. [82.67.153.177])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ea5be5c819sm7262115f8f.29.2026.12.16.06.29.16
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Wed, 16 Dec 2026 06:29:16 -0800 (PST)
From: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
To: qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org,
 =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
Subject: [PATCH 2/3] hw/i2c/omap_i2c: Remove omap_i2c_bus() helper
Date: Wed, 16 Dec 2026 15:29:00 +0100
Message-ID: <20261216142901.61930-3-philmd@oss.qualcomm.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261216142901.61930-1-philmd@oss.qualcomm.com>
References: <20261216142901.61930-1-philmd@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=K4+3jCWI c=1 sm=1 tr=0 ts=6b22a03e cx=c_pps
 a=N1BjEkVkxJi3uNfLdpvX3g==:117 a=nz36NW0qrpeEijYxj/H2Ew==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=NurnMQCyhBsrSOXGe88A:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=crWF4MFLhNY0qMRaF8an:22
X-Proofpoint-GUID: hdaLNvyIjUQ_Kfk7Bn3hVJ9ltHBUWQ-a
X-Proofpoint-ORIG-GUID: hdaLNvyIjUQ_Kfk7Bn3hVJ9ltHBUWQ-a
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA1NyBTYWx0ZWRfXzbFW7WKAkzTw
 Yc8nkhbmax3F5ThyB77jsJSyg1DfzVvisS4/UUyUYeyBWnQuhSvPAS5/UHcNkDrO+c3v8Y7zUio
 4VmI5nSW/PbES0ue8VkWSpPCbt1gzlxAnP/EKJYyskdFDoa57UqRCmdXK7+VRdTPEqXUSSUsJzY
 j3n2iRUftySJaXqqv9RZ3xzosED+pP0B/FEPsvK1YFhyQehZ4A2nNjXS0cAjC/x/ZH4BoScVIcm
 bNEZ0TaD3Wgnqbb4Ko8TlVdLHdgP9yipP0seUlhdy5YlbbSMqhrIrYyiRkA3U/6H5sNWSd/SbyI
 ogvz3cyaKsqfJ91ps7ZrKSTwvv15SkjJcG4mbor+1/ZWbYRy+nwVm44KPD0FyGXKs4PjHe1lEW1
 crE2QVzWS9yw8w2i36bJzpVrpgkVSwjS27ppQHO7DJNJwxWIml9WUaTK34JsI2742RK19CeHSCH
 hm7si/rbXU0KE+VxDUQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA1NyBTYWx0ZWRfXyZLuC9duMx7C
 K9ItDJaQuSerc4m4lewLqb2olzn0VvOP3IORAoY1wxX9RmfK+IJlV4VbSlDVbgaxuGdry9HeExa
 5jmyTgUrNTe915szuehYuhtpEomsaoY=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 adultscore=0 suspectscore=0 phishscore=0 clxscore=1015
 bulkscore=0 malwarescore=0 lowpriorityscore=0 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160057
Received-SPF: pass client-ip=205.220.168.131;
 envelope-from=philmd@oss.qualcomm.com; helo=mx0a-0031df01.pphosted.com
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

Last omap_i2c_bus() caller was removed in 2406e1e79f76
("hw/arm: Remove 'n800' and 'n810' machines"), remove.

Signed-off-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
---
 include/hw/arm/omap.h | 2 --
 hw/i2c/omap_i2c.c     | 6 ------
 2 files changed, 8 deletions(-)

diff --git a/include/hw/arm/omap.h b/include/hw/arm/omap.h
index 86438166cea7..9f744ac5e41e 100644
--- a/include/hw/arm/omap.h
+++ b/include/hw/arm/omap.h
@@ -311,8 +311,6 @@ void omap_mmc_set_clk(DeviceState *dev, omap_clk clk);
 
 
 /* omap_i2c.c */
-I2CBus *omap_i2c_bus(DeviceState *omap_i2c);
-
 struct omap_mpu_state_s {
     ARMCPU *cpu;
 
diff --git a/hw/i2c/omap_i2c.c b/hw/i2c/omap_i2c.c
index d6e28a1a8997..22bbefadb496 100644
--- a/hw/i2c/omap_i2c.c
+++ b/hw/i2c/omap_i2c.c
@@ -542,10 +542,4 @@ static void omap_i2c_register_types(void)
     type_register_static(&omap_i2c_info);
 }
 
-I2CBus *omap_i2c_bus(DeviceState *omap_i2c)
-{
-    OMAPI2CState *s = OMAP_I2C(omap_i2c);
-    return s->bus;
-}
-
 type_init(omap_i2c_register_types)
-- 
2.55.0


