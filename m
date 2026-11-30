Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FF43606A320
	for <qemu-devel@archiver.kernel.org>; Mon, 30 Nov 2026 21:55:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LIDsGA4x;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CLNw3RjE
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xY9Kl-00089r-JK; Mon, 30 Nov 2026 16:54:53 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xY9Ka-00084n-6o
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 16:54:40 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xY9KY-0000iP-Km
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 16:54:39 -0500
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6AUKQA0R3467233
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 21:54:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 TP+aS9zncwhJqty0XTq3ALN9pwNbFOEWKe8hDdfBWUE=; b=LIDsGA4xZIVtpmCk
 KWwnSU40Mm5k79J4mszl7Arvwj0XuKtm1zieuyhO4HscC9RhXM0/+TMAKsCDQcB1
 bWLMqj/JqERPP1OeRESkYurh5DcXMtj4seb+tJaVlvNwssChCPU11Yow1TLnnQ42
 6CFFOsvpNE77/33kSKW9udLPCCf64tXDb1WER8p9gdieauE+nMHEsDmyGi6RiQWD
 3sJkTrtaH7c2Li4bWOXLuvKVbYEf0nrLoo3P0e/ypjYds7/yu6pfeYUqU7HHn49o
 mqC92kq2AmLsRqkz3379X+qZ9CYams4VtiarwW1x/dRhFTa728aBdmcV/1+U7PDy
 ao9ayw==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com
 [209.85.222.200])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9ffgremt-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 21:54:37 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id
 af79cd13be357-947a607ec40so1118641285a.3
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 13:54:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796075677; x=1796680477; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=TP+aS9zncwhJqty0XTq3ALN9pwNbFOEWKe8hDdfBWUE=;
 b=CLNw3RjEp4kmZG55rSx4C1ea6506ln632wUg7TuTEViz0m3ze1AS50PoT+X2zRwdlV
 kRv7UiCLpnq/XV5n/T7s4/SuIat9uL5DriE2ZrRsfAGh65xadbkgyVrMsNbjmwiXoJss
 ZW0F9EBHMLQXcAZNiM/3CD+cevAv8BUgtGcDkPLzW7EalfsjFg79HyylMWtiViwOWOxf
 vvzlh0BtjVt1qPRrkADM6UV6gMnM3yMaGWeOcT+WLkFy97dQrX/ZRYL5mF5zgl8+TWnT
 ykfJ7UIDcEIN4Wzk0+G6+zxFZm1XB/UVdBnZHSQsrPuI9r5pV5mHmixqpfeNewEXJ31g
 RVXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796075677; x=1796680477;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=TP+aS9zncwhJqty0XTq3ALN9pwNbFOEWKe8hDdfBWUE=;
 b=0BAF/dEsSJY5F+e6JEbP28UIGWAOob1mMvysoO4y88Fa49Hzh8aQNWGbleSfJezrUI
 EI1O1uG/T78yapdDlprxE4TbOTn4ARAVWCRQsSjEGh5a/RMmvuohnYWEEIsFyqMkfJjz
 aF0xrSr5XddXzMcEdnGIv6568maxiSd/cOhzwKfmG9sWcKy4Y6X4jLGpNV0foAcCdLpa
 XK7sm8Rk/87YeJAT7q9vPkl9kvT+b/kiI0oXbMNWNJZnqPHolrx8WvdePHd2Tn7sAfl9
 G2r5Y+mjqYsHAh7YLZu5wd5yljspmEWeQE+Lpyt7HA5T+BlAUuJ2zItJ4TPQHog17MJs
 PScA==
X-Gm-Message-State: APuU4Z/JotmFh5UEExuQaIkbwnOV69eKkr9YUBwHJP8mdU6OwW5/Vd5k
 pIzH0XMx0V/dG+lVwThqZhbKB9AscUciHx13l3C+Z2kSjwDVXZDyzdENU/QHJmeGF4Bydy4CrMW
 HT9YfkezyfK5xXi0fPssGHPQFfpwd93trRBL3+xIiwnlFOGK+C0ISyJF8ABStwSgyXQ==
X-Gm-Gg: AZFdTZfizz1hbRIOnPoqOK8RNz0+v4SPkY6C+loSrkrKYCvOY0jWsj7wq7KDTAWkQiO
 cpnK0NMyDE9M3sAC/40YHIQVB/91dxqWQtobCAyMIhXmDd3N5KO1pLy28wBrT8u4T+kCvhDttTQ
 PMNs8nEfp4moPXd5zgDho+CGawJZ916JXA8HnA0kIctDiTB8eBVUyJsnQ0AsHi8CcJwUT4T21tY
 Exu/QYFNuy8HE/tM+UkHnKJEfDMBrIeK82bcJikHVqFuxDESGVhkaPyCJssnhbKI34tYg8IS3aB
 Sgtz0aOQjzAWNljGcVTqYGr++kznoN8jZ3zk1PdPCgs4g5NHrU1eSQZjzHGs1BAZHuy22zghw5t
 xnar/g8CRY9g7QkhNj3WqnBxfnY/aYJGWEGDlPdeDGlKMonDcQZJY+WenftpwYHyBLzJYswnPtA
 C66CjyXjkwIMBMIrOoqTbQT5JGfYNR8AFY3PnqSM7c
X-Received: by 2002:a05:620a:2610:b0:947:920d:3408 with SMTP id
 af79cd13be357-949bab188famr6761750785a.46.1796075676790; 
 Mon, 30 Nov 2026 13:54:36 -0800 (PST)
X-Received: by 2002:a05:620a:2610:b0:947:920d:3408 with SMTP id
 af79cd13be357-949bab188famr6761746785a.46.1796075676186; 
 Mon, 30 Nov 2026 13:54:36 -0800 (PST)
Received: from localhost.localdomain (alyon-655-1-564-32.w80-9.abo.wanadoo.fr.
 [80.9.105.32]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bb9067846esm710902265e9.4.2026.11.30.13.54.35
 for <qemu-devel@nongnu.org>
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Mon, 30 Nov 2026 13:54:35 -0800 (PST)
From: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
To: qemu-devel@nongnu.org
Subject: [PULL 05/11] hw/net/can/sja1000: fix receive FIFO corruption
Date: Mon, 30 Nov 2026 22:53:54 +0100
Message-ID: <20261130215401.90201-6-philmd@oss.qualcomm.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261130215401.90201-1-philmd@oss.qualcomm.com>
References: <20261130215401.90201-1-philmd@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA4OCBTYWx0ZWRfX4YTl3emD3//t
 +dwEk3GKw9cpYS0DvMFZFHDfKUpx8eH8GXUd3VvEGyVYNkKVAWP9S1d4ogA0VIEwE7gGGdqDCb+
 E/dJrs+ld76DzQovI3Wm13X2cKca5Stk9d8M/eOuOLRTr2riyaTCOXbi/sfYjzDBjAWGW/vgRuF
 h6pirtxprfRKA9BZuMpZ6OdrgHURMdQb3F9pfrgEzhkQ4oYtqUetAlfPl3gn20EEU5wlXdSoyJf
 sxZoITSxKKbqieDskkhN20Jh3veMBJRjtrrnpRxPHM86w+vCimqekNPqLG1oepjJw4J4HKNiKt2
 mAcADASdsF8iRbgCzN2lYzlA6hF8Om1+qJT3wBI/1F867MKuKqPDFCt3HXRR8ULTj2BBu90hEA2
 UDunPVpgzlli7a+FTEMokmgL7iZD17I9YCdSFSCVoiLH+8loRMAFOn+MG+QWUaOJmGSYeurnqFW
 Qn1LMnEDfFiXWYMgrfQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA4OCBTYWx0ZWRfX3MSDr/KFvN9h
 qX5qGbxkg7EhVAAZnrhX5S7RxMY91X43BHO077cucOz0Em4GBR14IgBd6aoDUdUEwjJfcD4h2DH
 oYIMxaVy7du7ukLqVb9UlSOJMMqeh7A=
X-Proofpoint-GUID: VspsVqUZ9sqo9XC4zaMspVrIEYRdVU6e
X-Authority-Analysis: v=2.4 cv=dvpOmFg4 c=1 sm=1 tr=0 ts=6b0df09d cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=lZDquRDjqjh+6htrSBzAZQ==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=a_U1oVfrAAAA:8 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=hzR4F5FO27x8Xalgk5oA:9
 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-ORIG-GUID: VspsVqUZ9sqo9XC4zaMspVrIEYRdVU6e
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

From: Haseeb Ashraf <haseeb.ashraf@siemens.com>

Remote frames carry a DLC but no payload.  Do not enqueue payload bytes
for RTR frames in PeliCAN or BasicCAN mode, since the release operation
otherwise consumes bytes which were never stored and leaves the FIFO
misaligned.  Preserve the CAN identifier when decoding a BasicCAN RTR
frame.

Reset the receive write pointer on both hardware and software reset so
the byte and frame counts remain consistent.

Fixes: 733210e75465 ("hw/net/can: SJA1000 chip register level emulation for QEMU")
Signed-off-by: Haseeb Ashraf <haseeb.ashraf@siemens.com>
Tested-by: Pavel Pisa <pisa@fel.cvut.cz>
Acked-by: Pavel Pisa <pisa@fel.cvut.cz>
Message-ID: <20261125110202.471181-2-haseebashraf091@gmail.com>
Signed-off-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
---
 hw/net/can/can_sja1000.c | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/hw/net/can/can_sja1000.c b/hw/net/can/can_sja1000.c
index 922431effbcd..23bec3b2107d 100644
--- a/hw/net/can/can_sja1000.c
+++ b/hw/net/can/can_sja1000.c
@@ -57,6 +57,7 @@ static void can_sja_software_reset(CanSJA1000State *s)
     s->status_pel  |= 0x34;
 
     s->rxbuf_start = 0x00;
+    s->rx_ptr      = 0x00;
     s->rxmsg_cnt   = 0x00;
     s->rx_cnt      = 0x00;
 }
@@ -69,6 +70,7 @@ void can_sja_hardware_reset(CanSJA1000State *s)
     s->interrupt_pel = 0x00;
     s->clock       = 0x00;
     s->rxbuf_start = 0x00;
+    s->rx_ptr      = 0x00;
     s->rxmsg_cnt   = 0x00;
     s->rx_cnt      = 0x00;
 
@@ -312,7 +314,7 @@ static void buff2frame_bas(const uint8_t *buff, qemu_can_frame *frame)
     frame->flags = 0;
     frame->can_id = ((buff[0] << 3) & (0xff << 3)) + ((buff[1] >> 5) & 0x07);
     if (buff[1] & 0x10) { /* RTR */
-        frame->can_id = QEMU_CAN_RTR_FLAG;
+        frame->can_id |= QEMU_CAN_RTR_FLAG;
     }
     frame->can_dlc = buff[1] & 0x0f;
 
@@ -345,6 +347,8 @@ static int frame2buff_pel(const qemu_can_frame *frame, uint8_t *buff)
     buff[0] = 0x0f & frame->can_dlc; /* DLC */
     if (frame->can_id & QEMU_CAN_RTR_FLAG) { /* RTR */
         buff[0] |= (1 << 6);
+        /* RTR DLC is the requested length, not payload stored in the FIFO. */
+        dlen = 0;
     }
     if (frame->can_id & QEMU_CAN_EFF_FLAG) { /* EFF */
         buff[0] |= (1 << 7);
@@ -392,6 +396,7 @@ static int frame2buff_bas(const qemu_can_frame *frame, uint8_t *buff)
     buff[1] = extract32(frame->can_id, 0, 3) << 5; /* ID.02~ID.00,xxxxx */
     if (frame->can_id & QEMU_CAN_RTR_FLAG) { /* RTR */
         buff[1] |= (1 << 4);
+        dlen = 0;
     }
     buff[1] |= frame->can_dlc & 0x0f;
     for (i = 0; i < dlen; i++) {
@@ -610,7 +615,10 @@ void can_sja_mem_write(CanSJA1000State *s, hwaddr addr, uint64_t val,
                 }
 
                 tmp8 = s->rx_buff[(s->rxbuf_start + 1) % SJA_RCV_BUF_LEN];
-                count = 2 + (tmp8 & 0x0f);
+                count = 2;
+                if (!(tmp8 & (1 << 4))) { /* DATA */
+                    count += tmp8 & 0x0f;
+                }
 
                 if (DEBUG_FILTER) {
                     qemu_log("[cansja]: message released from "
-- 
2.55.0


