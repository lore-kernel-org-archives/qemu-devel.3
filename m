Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 821A0606A31D
	for <qemu-devel@archiver.kernel.org>; Tue,  8 Dec 2026 22:58:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=e8J+vYCc;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZvXS2Otb
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xb48Y-0002d3-Dn; Tue, 08 Dec 2026 17:58:18 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xb48W-0002bp-8E
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 17:58:16 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xb48U-0000pG-Iz
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 17:58:15 -0500
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B8KjvSk3324602
 for <qemu-devel@nongnu.org>; Tue, 8 Dec 2026 22:58:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=qcppdkim1; bh=yEJzH/iB7rj
 Sq3DnygpxxZ9R3KnM0bXVfJ2elTnb3uY=; b=e8J+vYCciBPvjL2X8Gg192uVHOh
 UHdUj8lxbMRoAGZGM/fS4ME0QtCrsZeJOxrXskgtJhBubPa5Xq371PBXEJUZ4epd
 6QETH99xJWtOLPbWWBgEH2NQ8CwLJYZUi/JcTDK66eXP/mkhWSrFkIwtd8IjjG8z
 beom+Cfpd9jUMBZd6Hg3u0IGyH5qt1ZbZRh8M4acdF7EFell6bfC0Gcqiq6iJsJo
 V8fm77NJJ2WCYNp6XPgNR2Gy107dCsAwZJYepmi4NBiE09jcfF5qDzfa4mXbU42p
 fNyQqo1NiTBdfmDTt0K90YTY12G2+kioAyewde/Nmyfc0WSa2ud7EGkhIQQ==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com
 [74.125.82.197])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jerfh0ke2-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Tue, 08 Dec 2026 22:58:13 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id
 5a478bee46e88-33c35f5ca6cso438806eec.1
 for <qemu-devel@nongnu.org>; Tue, 08 Dec 2026 14:58:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796770693; x=1797375493; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=yEJzH/iB7rjSq3DnygpxxZ9R3KnM0bXVfJ2elTnb3uY=;
 b=ZvXS2OtbrA00WAITt0EA41fG1pIgxMFEPl/s0SK+GGkuB4nk+Ever7ocBH5mdnkWcG
 60XhBwiW7ud7HyVJDKgAeuMX8jWoLHpObO5WXgLoRCGaqciBqTrJ3RY++6tkdUlPYeXS
 tTclr1FkfzhBZJaE29Q+DfZd7Qveoa9r5HMbOZXnvXZr3uzTBRf1ASouBBovLzvSuj/N
 EpZjK/O8brj2CE4ISZPUXR6k6a1Ha8LC5A24oKupsflIwFKuL4TJbYD02NhuYn/ClU6b
 sMsgVzOEagzF1DQoeywPkcOhsxfXUKXbTk529O5lUOlg0jHCgdzhYC0iUNbwjBtw/Nje
 j2Mw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796770693; x=1797375493;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=yEJzH/iB7rjSq3DnygpxxZ9R3KnM0bXVfJ2elTnb3uY=;
 b=m2HMjbiUWi7I8cPwhyOrVGwLC+MLz4rSLzL5DGz/wLp8v84C+sWkoq+DXhx+PO3Ldi
 gpMzPYxOc3REfgakAcMN2I4txkwt53Kg+i9E8c53rjta6s+LMLxH6qt5zPgsL56rnjlN
 8hwPY4XvqKB7bpV8ak8olnBOLUvZoIrsYPIK8A7hO7WCEO785fcCsM6mPu5Qwldqf42Z
 0LPdB7vpdjiYBFpqBTYp/0AryMOkLhyJf7Mt3YdDIv/jQTaRnZH761NGW0Rugj6Mepuh
 GJMYT+/5VwPOv3IWa0Nn1UPcgMwWd/8TvVMBhFszBQDvNcOPzM9oSa3S60zrxht3RvMJ
 4eTA==
X-Gm-Message-State: AB4q+uH4uiybFgSHN1wbHKHz0K8q/kv+O86nBM27dUYtqYKmtQXeX9+I
 L670I1uWJDZgh9OVtiR/iKdFtS8MNddKMdPZZF3qm0Y8jp61ktZQjLZ9vAe1/u/4fuGhNGB+pPt
 PeCI85cLQbwpfhJyh+nKnqw3XA0hFAva6zqxRiEg4CL04r3+83f2xweMxviDDwzCGLw==
X-Gm-Gg: AZFdTZftHss7EllELgDU0wYx19B/wZmIgkGFQsJHy2Qdw7Sd9dyL9nXPFaXMfbXyOzK
 m0WpdE4JDz2k8A6xFATfIhg9h6F7+ds0p5rpBzzQ3THTgwaruJg/Yn9TF3oh+GsjOOi8ARAYX1D
 FXvmH4S+OF4E4R3hAqYwE7Z7Xx7PTDf8+tLykD2AmM/f677TigB/Be+IwN65FheGdn0XsLzDqgm
 FtH2tcjVw+UMuttUj33eNuGz2qZApbQEQzVf6GNatWouHhatrrCKDTnFKJ6g6RbK8bT4wxwowDH
 1eg3NFvezc0dB8h7j35JPN1iVB5DP2TknTHV/Ac9WqXUnlIW8F9tATOIjavzfnt3x/y5rtGc6hm
 oZWWuW2QPp/wKSQG7knRZ66Sas07DNO5WVH/lGwRJZvpk47hSVHp6kef3h59Yj5RF8tIFe4EbVr
 1C6oIpRA8UKuLKpyVamsTayIfNsZC9b3lCxQ==
X-Received: by 2002:a05:7300:d946:b0:386:c3ab:ab7d with SMTP id
 5a478bee46e88-389bc42a469mr721310eec.3.1796770692381; 
 Tue, 08 Dec 2026 14:58:12 -0800 (PST)
X-Received: by 2002:a05:7300:d946:b0:386:c3ab:ab7d with SMTP id
 5a478bee46e88-389bc42a469mr721289eec.3.1796770691660; 
 Tue, 08 Dec 2026 14:58:11 -0800 (PST)
Received: from debian.qualcomm.com (192-80-163-190.dyn.novuscom.net.
 [192.80.163.190]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-389bef23cdbsm1148312eec.4.2026.12.08.14.58.10
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 14:58:10 -0800 (PST)
From: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
To: qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>,
 Chao Liu <chao.liu@processmission.com>,
 Richard Henderson <richard.henderson@linaro.org>,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Paolo Bonzini <pbonzini@redhat.com>,
 "Edgar E. Iglesias" <edgar.iglesias@gmail.com>,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
Subject: [PATCH 03/15] hw/dma/pl330: always create an AddressSpace for DMA
Date: Tue,  8 Dec 2026 15:57:49 -0700
Message-ID: <20261208225801.1458801-4-pierrick.bouvier@oss.qualcomm.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261208225801.1458801-1-pierrick.bouvier@oss.qualcomm.com>
References: <20261208225801.1458801-1-pierrick.bouvier@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA4NCBTYWx0ZWRfXwaSDrBfYlEBT
 7G7xEH1fV8wEn+Vypn77qvvDsgeDnCKmrq3gIvUyp+94dpvU7JmkQvMOmtW34xFQ3Jz1fAAaAms
 3GpKLSB4S7GjlEmmh3cge6pwEoJYC+CTZvE/Y8TwNaAjrBX1M6HL4wuhig3+Qq4k1f1+FL9VIIs
 l0PZjJm8QMYPqD7fjETah0nAt20xtq1kew+splUScML0gtD0IdIw6x0QjnmYoV1DbNGmIBIMpDp
 V4INu7yEI7Ftd7e0gE/0eAfyT83NmDSIXVVcL8wP+bpcWfxoYDrNaOwp4QG3PhPnPzASduRQHzX
 /IQO8AFBT9clX5KAcqySE0bdTeMy/mXLLZ3IeUnNOod8fu8b/4JBuIG0PAljaUOPJVW/jUTGrq9
 0N/mKYcbAX0ZgXjH21cm43R3ZiBT72Ya9NxQxEuN3J1JmfRbRky4mpJPV61aakqEkDqSFs/Z5dR
 JXfuX33f5qMRxUuSDmQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA4NCBTYWx0ZWRfX9LcIG7V+/iQm
 gRWYzISeyF98o8pxtysVuVYFyndbX00+hU5TId7ptFvOmneGiN9kQxUaVERu9Qaa0vCr1UX9nFY
 0854jx83Z0RDieERaP+q+Py+Lwu3U4k=
X-Proofpoint-GUID: HQwzMUcf-9bsidXIIDTBcKX6X3uhkzn-
X-Proofpoint-ORIG-GUID: HQwzMUcf-9bsidXIIDTBcKX6X3uhkzn-
X-Authority-Analysis: v=2.4 cv=Wv++otfv c=1 sm=1 tr=0 ts=6b188b85 cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=9852oil1ID9t5xBSyQ/BEA==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=EUspDBNiAAAA:8
 a=yacNUXWjumjp9A0VZ2EA:9 a=O8hF6Hzn-FEA:10 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_04,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 bulkscore=0 spamscore=0 clxscore=1015 impostorscore=0
 adultscore=0 malwarescore=0 lowpriorityscore=0 priorityscore=1501
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612080084
Received-SPF: pass client-ip=205.220.180.131;
 envelope-from=pierrick.bouvier@oss.qualcomm.com;
 helo=mx0b-0031df01.pphosted.com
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Remove the existing optimization to reuse global address_space_memory,
and always create a new address space from mem_mr.

Signed-off-by: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
---
 hw/dma/pl330.c | 26 ++++++++++++++------------
 1 file changed, 14 insertions(+), 12 deletions(-)

diff --git a/hw/dma/pl330.c b/hw/dma/pl330.c
index 5a8df39d8f5..85d3616bfab 100644
--- a/hw/dma/pl330.c
+++ b/hw/dma/pl330.c
@@ -272,7 +272,7 @@ struct PL330State {
 
     /* Memory region that DMA operation access */
     MemoryRegion *mem_mr;
-    AddressSpace *mem_as;
+    AddressSpace mem_as;
 };
 
 static const VMStateDescription vmstate_pl330 = {
@@ -1101,7 +1101,7 @@ static inline const PL330InsnDesc *pl330_fetch_insn(PL330Chan *ch)
     uint8_t opcode;
     int i;
 
-    dma_memory_read(ch->parent->mem_as, ch->pc, &opcode, 1,
+    dma_memory_read(&ch->parent->mem_as, ch->pc, &opcode, 1,
                     MEMTXATTRS_UNSPECIFIED);
     for (i = 0; insn_desc[i].size; i++) {
         if ((opcode & insn_desc[i].opmask) == insn_desc[i].opcode) {
@@ -1116,7 +1116,7 @@ static inline void pl330_exec_insn(PL330Chan *ch, const PL330InsnDesc *insn)
     uint8_t buf[PL330_INSN_MAXSIZE];
 
     assert(insn->size <= PL330_INSN_MAXSIZE);
-    dma_memory_read(ch->parent->mem_as, ch->pc, buf, insn->size,
+    dma_memory_read(&ch->parent->mem_as, ch->pc, buf, insn->size,
                     MEMTXATTRS_UNSPECIFIED);
     insn->exec(ch, buf[0], &buf[1], insn->size - 1);
 }
@@ -1181,7 +1181,7 @@ static int pl330_exec_cycle(PL330Chan *channel)
     if (q != NULL && q->len <= pl330_fifo_num_free(&s->fifo)) {
         int len = q->len - (q->addr & (q->len - 1));
 
-        dma_memory_read(s->mem_as, q->addr, buf, len,
+        dma_memory_read(&s->mem_as, q->addr, buf, len,
                         MEMTXATTRS_UNSPECIFIED);
         trace_pl330_exec_cycle(q->addr, len);
         if (trace_event_get_state_backends(TRACE_PL330_HEXDUMP)) {
@@ -1213,7 +1213,7 @@ static int pl330_exec_cycle(PL330Chan *channel)
             fifo_res = pl330_fifo_get(&s->fifo, buf, len, q->tag);
         }
         if (fifo_res == PL330_FIFO_OK || q->z) {
-            dma_memory_write(s->mem_as, q->addr, buf, len,
+            dma_memory_write(&s->mem_as, q->addr, buf, len,
                              MEMTXATTRS_UNSPECIFIED);
             trace_pl330_exec_cycle(q->addr, len);
             if (trace_event_get_state_backends(TRACE_PL330_HEXDUMP)) {
@@ -1562,13 +1562,6 @@ static void pl330_realize(DeviceState *dev, Error **errp)
     if (!s->mem_mr) {
         error_setg(errp, "'memory' link is not set");
         return;
-    } else if (s->mem_mr == get_system_memory()) {
-        /* Avoid creating new AS for system memory. */
-        s->mem_as = &address_space_memory;
-    } else {
-        s->mem_as = g_new0(AddressSpace, 1);
-        address_space_init(s->mem_as, s->mem_mr,
-                           memory_region_name(s->mem_mr));
     }
 
     s->timer = timer_new_ns(QEMU_CLOCK_VIRTUAL, pl330_exec_cycle_timer, s);
@@ -1642,6 +1635,14 @@ static void pl330_realize(DeviceState *dev, Error **errp)
     pl330_queue_init(&s->read_queue, s->rd_q_dep, s);
     pl330_queue_init(&s->write_queue, s->wr_q_dep, s);
     pl330_fifo_init(&s->fifo, s->data_width / 4 * s->data_buffer_dep);
+    address_space_init(&s->mem_as, s->mem_mr, memory_region_name(s->mem_mr));
+}
+
+static void pl330_unrealize(DeviceState *dev)
+{
+    PL330State *s = PL330(dev);
+
+    address_space_destroy(&s->mem_as);
 }
 
 static const Property pl330_properties[] = {
@@ -1674,6 +1675,7 @@ static void pl330_class_init(ObjectClass *klass, const void *data)
     DeviceClass *dc = DEVICE_CLASS(klass);
 
     dc->realize = pl330_realize;
+    dc->unrealize = pl330_unrealize;
     device_class_set_legacy_reset(dc, pl330_reset);
     device_class_set_props(dc, pl330_properties);
     dc->vmsd = &vmstate_pl330;
-- 
2.47.3


