Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C40B606A327
	for <qemu-devel@archiver.kernel.org>; Wed, 16 Dec 2026 15:36:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lB/bm53B;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HRkSCol0
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdr2I-0006Ne-0R; Wed, 16 Dec 2026 10:35:22 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xdr0p-0005kW-3L
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 10:33:51 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xdr0n-0005IX-2M
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 10:33:50 -0500
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BGBbNw42030869
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 15:33:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 flnYzziZNqka0U/Mb1WrMkhKy6v3tZ8AQ8FN3Ehq+lk=; b=lB/bm53BtEiQbq6Z
 Fl31ns6Al7OgLOJhRtyFpn0I98ihWJEF+NriPl3jM8y9EzV7Wwy6HAQtj4+CNbHx
 fo/U8dza5Zz6xfV7ARDbPK3ZUZJv6OopRzytoT7GtiKhG7HWSbE1Z7b3M7063rm4
 uQPWXmBFJ0+ezSURf7CSU2DaTwl2VbyldFk1iib7tIwID4r7xPlWmx5AZyZBoW5t
 lpIhFp5YTw9sgMekN9icZxETvXhnjQjLKECS6hfkxO/pVeC5ZGyPJYnHYaLtPPqi
 ZnunSNJ5NB9Hp4Iw+ZgmSJrjs7sXnWFbK+B6NIVV2+vJb+ZmbHC66lPYKNT+2MRx
 Zvgr4Q==
Received: from mail-ua1-f72.google.com (mail-ua1-f72.google.com
 [209.85.222.72])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkhhjk4rd-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 15:33:47 +0000 (GMT)
Received: by mail-ua1-f72.google.com with SMTP id
 a1e0cc1a2514c-99e09f506e8so187029241.2
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 07:33:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797435226; x=1798040026; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=flnYzziZNqka0U/Mb1WrMkhKy6v3tZ8AQ8FN3Ehq+lk=;
 b=HRkSCol0iZ6BRIueWffYxRphXX+AITc4uNyxVawyfW9P1EFWUlpb11R3R+uLyQ6J0g
 /m+hrbn1kLPd9AgepJE/QzRp6xycrRp8XdSx8Y5utcZ3afuixJ4ZMvpfAybucdZASjdL
 PEomUrB/cRrzCQ23Rt8eNMQ9exxFDD9kfrMPNv5W6uML+mvIJOced57bwHZvD1PxcbbW
 XUzhykS3Vq53eagUqJpAqhH5TIO6fisY/4grX8dufrh+sVJvEHnHbL1mHJomJsy7Fv5n
 ZJTSGPmx7oU2UMCXI2d/wnpW6zaMXtFfvR6FHBsxVaG3IPMxWaiGINdKP5RXZ5YrFMTR
 H2/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797435226; x=1798040026;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=flnYzziZNqka0U/Mb1WrMkhKy6v3tZ8AQ8FN3Ehq+lk=;
 b=2SsKbVfte3P+AYgM4e5sC/4aTbTP7YSrlbYMdraVnG+ECUfh9b6N9J90Qw/64yJNON
 +RDCf48HhOnokwjPvFpSFgn7aI88tnkN+CF/gCmSh2fpuE7ayNB17Fo9D3S44nkJH90v
 bN5HsJXsds4JUGbuf9n13VWp3EZf8OCAlnRlSnITTHKMENF/gQmXHezFtSvP07SgK8Yl
 FssbDwaWA6hj5WhhLttI7HXh9J59dPN6/lqjF3+GRCGf7VXYVkm0/00NOPSZCtZ2DF+2
 UD2EN+1TCY9p0a15KGeW+Z6m8MaJA8ZWtgk4yL4PEVl4fYhyEKsZleAyiVxpif6/ZlBC
 4oKg==
X-Gm-Message-State: AB4q+uEKADG/NNeossffbusULlNbkQ9S4Anyoxm9BNsHqj7sZWsxHrp3
 W7NvUzZ+r5bEwg0Pz91XQRPxJa4dJ2nb5jIFGwh6yRb/sZwL+SqYQfL/ZGdcwHOOgeGq9k/P38/
 dTAq7cYYwL+lBN1S3yZYxVoBV7HsWhcfeyUouTZHtCgyC98XfKnwimiyF18Amr2bWWs6G
X-Gm-Gg: AZFdTZdF/EmZAFVDDRB4hhsEWfHPJoMFh46qg+FWB6vC40nzwW+9kSkemtznL+20nan
 PbDvICOHkxirZWocp672ui3+gN+vm8b3cxrNT6/VWgjClT28qL370u4xy7WLxQcOUxMH+Bo0Noe
 Ve0Ogi0zxAbOOBL3diKRHnybB70VfjEU0LF3st87iptNINwC7SEA1N0/CjwpDfOtCOzXLaszDdL
 lkHNJIM0BHWxlE3fV5TjIU1sqdm41SS6tFQeQFEFRBQWv3afiZccsCpJzS8nLBceSswhXQTqNju
 pXLAGbU84TusCoormiSQPnoF6Q21+VNWKquSojuyfEYiOAhua3pEYZ1LysnlnrN0wpJyZisDBSx
 TNyCPFrGdhQ+y9AaN0UqhWvxbxk8mWyy8FaFPf5CBsM1FwS0uiRJyjtvHrT7kwFt04oCJsN29LK
 rIXGRuDYCa1WBdNxMKrk7xQury
X-Received: by 2002:a05:6102:5791:b0:7db:320c:8f33 with SMTP id
 ada2fe7eead31-7dbd24e34e5mr801700137.20.1797435226001; 
 Wed, 16 Dec 2026 07:33:46 -0800 (PST)
X-Received: by 2002:a05:6102:5791:b0:7db:320c:8f33 with SMTP id
 ada2fe7eead31-7dbd24e34e5mr801693137.20.1797435225500; 
 Wed, 16 Dec 2026 07:33:45 -0800 (PST)
Received: from localhost.localdomain (pmd666.hd.free.fr. [82.67.153.177])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bd93496beasm40376895e9.5.2026.12.16.07.33.44
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Wed, 16 Dec 2026 07:33:44 -0800 (PST)
From: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
To: qemu-devel@nongnu.org
Cc: Paolo Bonzini <pbonzini@redhat.com>,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>, qemu-ppc@nongnu.org,
 =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 "Michael S. Tsirkin" <mst@redhat.com>
Subject: [PATCH v2 1/5] hw/dma/i8257: Factor i8257_dma_addr() out
Date: Wed, 16 Dec 2026 16:33:31 +0100
Message-ID: <20261216153336.84683-2-philmd@oss.qualcomm.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261216153336.84683-1-philmd@oss.qualcomm.com>
References: <20261216153336.84683-1-philmd@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: Bnna_AVF2wvOHhPgNI0uTtfkrb0imcK7
X-Proofpoint-ORIG-GUID: Bnna_AVF2wvOHhPgNI0uTtfkrb0imcK7
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA2MSBTYWx0ZWRfX9qkZJEkxGQw6
 r3RG80W2G103jhK2RTAcfBwBTar7NkroZukcD+cs6kbtW0H98RJ2wiynB7C150OKtlSR6fblv9r
 tscO5nlqgCOTw5QtgZC6WRnci8Khrqw=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA2MSBTYWx0ZWRfX2gnu087L2E64
 vXIlA5lVNGDEjzm1EBVAju5J2RFpdyB3MagtN6SsUWs14iXMZeIpwA0MADla24UTiu7h2CjU9Jf
 4gNjEPbDbjg9aJW2K4FOwg5b7FMa85WhwdyiPrM3gf73lblrnWtWHRoX2CvfKskFkR0uYzcytXH
 p0gt+44FXyZ2SOiLT/aVLH/pWYNmbaHohlgFjweNVG3sJNG5tGnfEgcw9TcHfOeL4U9RUeBWsLe
 E7uCuL2AmyS8uZFClM+D96tNvs4D969x+/PF2rXnGPADzJ4moq0OWrCSZExr1pI9IX6Am480gGC
 E8dFALljOCDoQrDLN6qoJP0I+I+2cMOFQUPHA8HTHiliJUEFXJwcOR3CqMBuWFqUeINQh2q6Acs
 5pfrR1YK+FyOspKUtshqdDwOYkd2cwUYywM2K0ODIgE03hhNSbP+F/QQLD4hE+X+h/VsRiQWzCw
 2I/uoJunC/ZLMFsHx8g==
X-Authority-Analysis: v=2.4 cv=M/bYuCws c=1 sm=1 tr=0 ts=6b22af5b cx=c_pps
 a=ULNsgckmlI/WJG3HAyAuOQ==:117 a=nz36NW0qrpeEijYxj/H2Ew==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=Smzwr9LdhtqzGMemG_gA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=1WsBpfsz9X-RYQiigVTh:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 adultscore=0 malwarescore=0 spamscore=0
 suspectscore=0 impostorscore=0 bulkscore=0 phishscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160061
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
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Move the address computation into a helper, to prepare
fixing decrement mode. No functional change.

Signed-off-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
---
 hw/dma/i8257.c | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/hw/dma/i8257.c b/hw/dma/i8257.c
index 8ff4cbf4972a..d9ee8060b904 100644
--- a/hw/dma/i8257.c
+++ b/hw/dma/i8257.c
@@ -407,12 +407,20 @@ static bool i8257_is_verify_transfer(I8257Regs *r)
     return (r->mode & 0x0c) == 0;
 }
 
+/* Return the memory address of byte @pos of the current transfer */
+static hwaddr i8257_dma_addr(I8257State *d, I8257Regs *r, int pos)
+{
+    hwaddr addr = ((r->pageh & 0x7f) << 24) | (r->page << 16) | r->now[ADDR];
+
+    return addr + pos;
+}
+
 static int i8257_dma_read_memory(IsaDma *obj, int nchan, void *buf, int pos,
                                  int len)
 {
     I8257State *d = I8257(obj);
     I8257Regs *r = &d->regs[nchan & 3];
-    hwaddr addr = ((r->pageh & 0x7f) << 24) | (r->page << 16) | r->now[ADDR];
+    hwaddr addr = i8257_dma_addr(d, r, 0);
 
     if (i8257_is_verify_transfer(r)) {
         /*
@@ -453,7 +461,7 @@ static int i8257_dma_write_memory(IsaDma *obj, int nchan, void *buf, int pos,
 {
     I8257State *s = I8257(obj);
     I8257Regs *r = &s->regs[nchan & 3];
-    hwaddr addr = ((r->pageh & 0x7f) << 24) | (r->page << 16) | r->now[ADDR];
+    hwaddr addr = i8257_dma_addr(s, r, 0);
 
     if (i8257_is_verify_transfer(r)) {
         return len;
-- 
2.55.0


