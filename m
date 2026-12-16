Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F278606A31D
	for <qemu-devel@archiver.kernel.org>; Wed, 16 Dec 2026 23:14:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=poabvGL9;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=S5cmtgwi
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdyBG-0006RY-Ky; Wed, 16 Dec 2026 18:13:06 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xdyBB-0006LG-4B
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 18:13:01 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xdyB9-0002KO-5c
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 18:13:00 -0500
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BGK6eZu461349
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 23:12:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 uuvUKqNj8KI2NRBYcBHYXZ7Uc6gEXYJyNgZuKQd7Mek=; b=poabvGL988L0qj5S
 aubaOoav+j5VqvdpKMLKaScLbgaIyuwjlT+prUTeZ+x07ati0sRcx7PFCwIA7btq
 zqCfFMTwZOJWNePPEppVmbaHB1mIcCc5aBC46P8P1tGmZ1/8LH4YOpYTY8vLF2EZ
 POpNGJlmX7QzBJfFvWv7lQod3WYiSx5erp54Lw4fnlsO+2vjV+SzxheeLD87/u4+
 5GRNpslm/zNDxMtsSP6D8OCqRUwviCSxIv5dKW6vPMZl1Qp2bBMdOaQuPNwlL+k4
 bOaUPtj0kLZZ6HBH3br9O/eEjURZiFoVh+GQx1VDNBTGljJKHxj3LnEaaEykLYtu
 fhr72A==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com
 [74.125.82.197])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkxrbhcrg-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 23:12:57 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id
 5a478bee46e88-386c3309469so136824eec.0
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 15:12:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797462777; x=1798067577; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=uuvUKqNj8KI2NRBYcBHYXZ7Uc6gEXYJyNgZuKQd7Mek=;
 b=S5cmtgwinzLH1FmUuMIA6u04Gkl5rGoGLSDv3yvVbTSytt8Vg1XU4DufkaBpr7Esyc
 Sthy9IdsGqmX//BkpvdUBvujzxi1xfSOKFCkDz4rJgGkTIJeUOWTJOXJE4uaez5jHGlW
 9Ia+jfyBi2fONsUpWD0Ko9hMw7/Gb6G22zrM+DtgJMLGQABk97Qxqy1fYVevFZG95LT3
 xEB271JCwMjMxfY5m+NVKGXdxJ4VVzPx7hcwnu1ZiYjFByc4cls7tFMqPLsV1sFJv2S/
 QArd9iCK3lM8OQlb5ff8JNN5jBY3voohWPlcMHUKl73TKmiT9JYNYZEQTsBOuoO7bDJn
 T7Pg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797462777; x=1798067577;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=uuvUKqNj8KI2NRBYcBHYXZ7Uc6gEXYJyNgZuKQd7Mek=;
 b=bHGuOEBeSuW3msFvzW2oICqE7xf+PWwMk5riwuJFIRvzDZmZWGRI7hFdu9Lg5UcXmg
 gyYICGy2k4m+01lQTJ69XBJ1xiMiH/LEfnmyRQoc4NU6RlTmkzqeAJhz543yw9NC6vJ9
 vd05RVLvyqoj1IY0v8etzt67y+gDZF7qFsUcJvfG7V54dkXfvCI7mVftOnmDgXsPajCg
 EfanWRynoZXpVAJz7RWXsA3/Af246OFkUiV9eKH121+FgMPfdnAXrR7HLFTfvJLQfUC3
 6SkcrvuaGiGvIK6GwOlaKRSf9aeJoFJEaeu8Otf29sRnR1vQxGGZZmhFwITKrXmpeDVQ
 2iWg==
X-Gm-Message-State: AB4q+uG/cPyKxzHYGy0q1gB0xCS6G2n2IqTZcxlBGJ49zIPZUmqxJKVQ
 xsCTtRfz2ghHS2LDm3oPWEfIvxQqtt1UCejZ0cXUAOWqNziysKvuv9vM7REYQDeZtoMDMsiKUa5
 nY9doyvXZ2DbnDTCHnJkaStEDMEB7BmnDQxJw8eYVJEeqD45y/yQoqP+9lCcI0kwzMg==
X-Gm-Gg: AZFdTZeRykIjL6e+yU5gOF/A6GPoAvLV4ZRP6cMJHYk2l73Hq5uV4PdZLoNMGvMhfNx
 9js2iuqPaydZGStsa+jsoMw6/un40UB8Od5RpbNQe6wqaE+VFZSQQ5Bvwl0BajVNGaZvhzW5uWd
 W6ggLVx6dyHUE6sEbNt7XGBgWcUIGvfJBM7hzCDoJqBQ52qkyJLl9oWgutkOd8neWJ9bUMwt4xg
 UGbgRC0a3Iztpv7Z+1zuHq3UEm+OxiBLf77/AvsbiyeaFKjFDvVuDz9gUA5VmS/nmdmz39H1uH2
 h1aum7rlJuUiji+s5yJq15AWtAMi9XSNrMZW2NS68mRI7XNPOP3UBr+/ODX7ek1EXJYtpkP/pDa
 OKhW5QabHDwFWYXZ6MXk8Oe/u9huWd3LVoJJLH6hn3uNzrZsESWLiipUFuq580KdS33lGI+yqPC
 0EcaO2szPWFPKJq+evDjhdpVuseBcxW8znknQzKpx2XC1j
X-Received: by 2002:a05:7301:1f06:b0:381:a3bb:f945 with SMTP id
 5a478bee46e88-38a543d5c6fmr5650082eec.22.1797462776762; 
 Wed, 16 Dec 2026 15:12:56 -0800 (PST)
X-Received: by 2002:a05:7301:1f06:b0:381:a3bb:f945 with SMTP id
 5a478bee46e88-38a543d5c6fmr5650059eec.22.1797462776217; 
 Wed, 16 Dec 2026 15:12:56 -0800 (PST)
Received: from debian.qualcomm.com (192-80-163-190.dyn.novuscom.net.
 [192.80.163.190]) by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1b78409a9f3sm13662605c88.2.2026.12.16.15.12.55
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 15:12:55 -0800 (PST)
From: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
To: qemu-devel@nongnu.org
Cc: Chao Liu <chao.liu@processmission.com>,
 Richard Henderson <richard.henderson@linaro.org>,
 Peter Maydell <peter.maydell@linaro.org>,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 Paolo Bonzini <pbonzini@redhat.com>,
 "Edgar E. Iglesias" <edgar.iglesias@gmail.com>,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
Subject: [PATCH v2 03/15] hw/dma/pl330: always create an AddressSpace for DMA
Date: Wed, 16 Dec 2026 16:12:20 -0700
Message-ID: <20261216231232.85017-4-pierrick.bouvier@oss.qualcomm.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261216231232.85017-1-pierrick.bouvier@oss.qualcomm.com>
References: <20261216231232.85017-1-pierrick.bouvier@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: njndfzkuPi-nY5kL2nKPC20_wVaz7K10
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA5MiBTYWx0ZWRfX+t52J1Ix2Buz
 FuQc7iJNA56Dh28wxzjugkliWTDPg4WpzL6VpJlgpu+bnJr9aLQV7wataMQ4lRi99d8aZULznO3
 hMWGy2Ekyv9BH5i8zqKuPQqsAEDk4hY=
X-Authority-Analysis: v=2.4 cv=BLgmP1QG c=1 sm=1 tr=0 ts=6b231af9 cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=9852oil1ID9t5xBSyQ/BEA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=yacNUXWjumjp9A0VZ2EA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=O8hF6Hzn-FEA:10 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-ORIG-GUID: njndfzkuPi-nY5kL2nKPC20_wVaz7K10
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA5MiBTYWx0ZWRfX+S/Pc6w6/4mW
 5zm5p3gZIMUVxj8kXfON4za+oXqbd5MDDfdl0LCUy/vV7oNaCWJiUyRkX8+IbQnduRTmXiB0h2n
 Oxojt4xgHPi+EqW5deVlKRvbH2hHHhYkfXxACQ5hwDQ7lFGlyufCzvR7Z+rVrahETmOlvYibi4f
 4LJJ5PWmjhzQSDo1v0Q4lBXlWkO1nnFtvSUj5bekNhiZAUWIN7oTTSU7BuGdDV3zlGJ9x+QPF4U
 VrlT4H4v4Zs7Zu3WYYiv2lg7Cj3N4Dr6vS+55MViaZGgpf+VkqkNipLN7K7hi1gDLnBAxxRUywK
 vp8h3kjJJAQ6HG45R1b1kwYPdFX/VqdCN4H7FLR+nIu4cK8tsjlc1YbXaip4dbpPV4ud0totRPn
 kRaMcyYNixiGHPtXqUC4KV7o3er4gLoW1XV5s1XUmznTLsel3EB4epuvkgFQFa84eM82WDXY8v5
 BjSBGt21dG4bDabT9zQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 suspectscore=0 lowpriorityscore=0 adultscore=0
 impostorscore=0 bulkscore=0 phishscore=0 malwarescore=0 clxscore=1015
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612160092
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

Reviewed-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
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


