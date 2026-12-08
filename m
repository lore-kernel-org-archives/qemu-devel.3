Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E713606A31D
	for <qemu-devel@archiver.kernel.org>; Tue,  8 Dec 2026 18:37:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FtAfK5YT;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AZqLaEcB
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xb03T-0000hs-6y; Tue, 08 Dec 2026 13:36:47 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xb03R-0000cK-Rk
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 13:36:45 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xb03P-00067m-Sd
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 13:36:45 -0500
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B8I7581127258
 for <qemu-devel@nongnu.org>; Tue, 8 Dec 2026 18:36:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 J50tF0pwzrdENsWeroOuaSSTUJ2Q4FTQoVpKYmhGebQ=; b=FtAfK5YTsLrPYpKc
 ZK3jl1jfx4k/BUxerwyergFkES7l8qDTxBYqARsRCULmQoGgTdNITRJZnb0pYazb
 4Wh4ma+FVp+cMIosQz83XQ47qqDunq0gtv+QZ5+4S3Tfd1iY4qIcGyGpFzj55qvO
 MnqAOoiwDW4YE0QqjQgdiNSrKEjKxHY5ktkGxlY6AKyKCKf7uQVtCPYtx2/wdYzT
 yPBXyxsRp5qqoA8VBLLO05Bgp5LiqkMci94+3P6tKMoAsSN1XZwq4mLW1KEmEgYL
 fnxCo5TXXCFu1bNo/qfHZwQtriMb7t9AE7wz35B6Np8yEEw5Wov9qF4oT2NqohOB
 m2Fyww==
Received: from mail-qv1-f71.google.com (mail-qv1-f71.google.com
 [209.85.219.71])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jej2j1hwv-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Tue, 08 Dec 2026 18:36:42 +0000 (GMT)
Received: by mail-qv1-f71.google.com with SMTP id
 6a1803df08f44-921dfb7ca12so2615096d6.1
 for <qemu-devel@nongnu.org>; Tue, 08 Dec 2026 10:36:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796755001; x=1797359801; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=J50tF0pwzrdENsWeroOuaSSTUJ2Q4FTQoVpKYmhGebQ=;
 b=AZqLaEcBY5r3pkFFolduON4GPh3mOFOw0CeL42KqnqzDPr0MNNLvxIEuu/akLfps10
 v4PGoaWvc7x6GsH+3lxTfs9rbQGKSSWLRoeBIUAfPl2LKzpgBexGGwgBSdqpB5GquJdu
 93SGY7HwqxG/qRIGCl6vL4anLF8RHFoY5mrakVWGeIsuatXp6iquoA+jCAlFwNFEMPHs
 OSvv9FCVB2UWumdjron/BjYMoaOEmn+v3I0bmvL576Qgyp+FiwxiAO6RYBQNqYSFtMIG
 Oy3QhMnR44KhjKpnCAV1lreAtFH9eJyofigCp1cvBXQr2nuubNVU6h/LRlag+gJIZn7x
 xW7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796755001; x=1797359801;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=J50tF0pwzrdENsWeroOuaSSTUJ2Q4FTQoVpKYmhGebQ=;
 b=q82Eu/mnusAGhH/dfTyBNDUal0YaBZsQ8SXqzJuj6wR4c5AfP2CNAs/P7ERLjbWNDf
 JKCDTAo+yl5Ocpk9Iy5R3KioSCkSfELrfeCncY6btsfWGE80NNxgQj7nfTF1xjlSDUgm
 jylbqjSi2/pSLMrIUYJocuZnM3TxFwefl3Q3ebwGYk1YI5o+R+rp7Urfo8HmxzgPhfjG
 ySu7nDP3vRavO5oQ6Ru/y2HNfgXqzWfCFDp0pzyxnvuOFpwQBmxFG3gM8hjGbciZbbSe
 sWEK3Psui1EhJxrPGqckIHTz7nRaBv0miLqKCIR2toiRMaRpDJC+8yo7Iif/+06NepQw
 J4wg==
X-Gm-Message-State: APuU4Z+9sD/RyR/RhTCpdJWrm1u8lM22ZV8nRxi43IEEnPSsSXummc4z
 0epzmNSPPn84sZz8mva/z8iVEvMAlLHMNdDuFGNB8nqhTKyiyg6SPxjdDPBm1YfDm5tpbWL5f/W
 fMZ6SkaMFvO5yHUXWfBCRhILSd05jNsB1rrQg2yLzbd0HeaBvS00GHhwHBH47CWuINsOO
X-Gm-Gg: AZFdTZc7GxuTC+GYPbGAB9JuSYJLGNdQjzBwlMmZv0tH3G+RBpxYY98P4HksiYnjazW
 u6SlaNX+df0N4B+75nf4ggyvBswyg8PaaLBzR/eJAQaBGhci6KIskQEHkqyPAgOjtJNcZ/62t/Y
 jYtWnrT5VzKbU07b0PrDpcBZGSN0X6YHu20FjEHhoMxNez/VNGhd8MjvoX98GCRrXJRp5eg0hTf
 pUv3dH+eZIjYvrUUiWtLgg4xYQigJ/PiG5BYsQ4NTe6Wq23rKi2Oj0f8fMCfAe2i5xGxwH+HH3K
 Y+1oZ7VggBlru/zntlYXj139LXqsQGBMiqx7mdmiOWl/BrHioJ/8IS4DHZUlU9WORSSAZb2ZP0+
 UqdkIgRYw9zKSTrq9Pc3Z5fy0ITwK/NqRYee0azQcuCAvdjzNQOE9gOf2cbITNkVZuGrtqg+37M
 v42HegunJenIrf9Q==
X-Received: by 2002:a05:620a:4149:b0:949:5872:be1b with SMTP id
 af79cd13be357-94ac2eca0fdmr76242685a.39.1796755001102; 
 Tue, 08 Dec 2026 10:36:41 -0800 (PST)
X-Received: by 2002:a05:620a:4149:b0:949:5872:be1b with SMTP id
 af79cd13be357-94ac2eca0fdmr76238185a.39.1796755000415; 
 Tue, 08 Dec 2026 10:36:40 -0800 (PST)
Received: from localhost.localdomain (pmd666.hd.free.fr. [82.67.153.177])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc0ec59ed6sm5081385e9.1.2026.12.08.10.36.39
 for <qemu-devel@nongnu.org>
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Tue, 08 Dec 2026 10:36:39 -0800 (PST)
From: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
To: qemu-devel@nongnu.org
Subject: [PULL 5/9] hw/usb: reject a transfer whose direction contradicts its
 endpoint
Date: Tue,  8 Dec 2026 19:35:59 +0100
Message-ID: <20261208183603.93556-6-philmd@oss.qualcomm.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261208183603.93556-1-philmd@oss.qualcomm.com>
References: <20261208183603.93556-1-philmd@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: MgTdW0bje_YHtQJy_Y6ClHgSxC5rorvj
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA2NyBTYWx0ZWRfX05W7ZEFKTbAg
 xZexCtXihGqXjbS6ctMdvb2MwSkhDjD3SPHehXUD1c1HmzajwkiyGJaxB81Q1hJi1LyscmSqBW2
 QC9f1eEogtU7xEFsgTzHbjzZBxwOg/xdZenXwL3Qn9rhGPpCZ8yI+aoD5qCfDIw0RIUov6AxuFT
 iMvrmsDtk+tvuU4KQY3kSalVpGDt7SunAXxEdwYAOuP2D0+zaEL9m6NHqs9yyhgaYbXV99wHuHF
 0B52+eVXC0D3wh6prp7EZxmTfvtvD3snVQaCar2JzoDOQELVlZSlGOxcCBSZuRkDKRWty4Kshy6
 eyWMLLoYYImBKKC3jEtwjmApymUlqCwzSxovubc0tcaqv0xLYU/YVNSd7WUcvzWijlMxtzDtFSz
 Dd9aQnnEEDGouS6Iw/zGNlzMgGAQZLY1+drwZfanpmq9GqHl86NEHceuNxT1r5A3w8cpZ4a7BB8
 HRtu2aRzhs7SoZ6CEpA==
X-Authority-Analysis: v=2.4 cv=XI+l2ghE c=1 sm=1 tr=0 ts=6b184e3a cx=c_pps
 a=UgVkIMxJMSkC9lv97toC5g==:117 a=nz36NW0qrpeEijYxj/H2Ew==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=4SlX89aWAAAA:8 a=p0WdMEafAAAA:8 a=69wJf7TsAAAA:8 a=KKAkSRfTAAAA:8
 a=20KFwNOVAAAA:8 a=EUspDBNiAAAA:8 a=B5UAtFWKrpXDuXzKW40A:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=1HOtulTD9v-eNWfpl4qZ:22 a=qIx2nU7IdU_1CXe8LLAW:22
 a=Fg1AiH1G6rFz08G2ETeA:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-GUID: MgTdW0bje_YHtQJy_Y6ClHgSxC5rorvj
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA2NyBTYWx0ZWRfXxd9d8eQbXzow
 r8x7dDawJHv9Ki3KwDu5ume/Njr7HZHN2Hi/jb3+8BrzDMQBEILJwc9xfisxJLj9BIFDe7yoWCu
 q/zHqexB38/cI77R1VlmesnR8AFO6as=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_03,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 phishscore=0 lowpriorityscore=0 suspectscore=0
 impostorscore=0 malwarescore=0 adultscore=0 clxscore=1015 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080067
Received-SPF: pass client-ip=205.220.168.131;
 envelope-from=philmd@oss.qualcomm.com; helo=mx0a-0031df01.pphosted.com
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
X-Spam-Status: No, score=-24.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Shubham Antil <shubham@octane.security>

A non-control USB endpoint is unidirectional, so the token direction of a
data transfer must agree with the direction of the endpoint object it is
delivered to.  Every host controller derives both from the same source and
so preserves this -- except xHCI, which takes the transfer direction from
the endpoint *type* (EP_TYPE, hw/usb/hcd-xhci.c:xhci_setup_packet()) but
selects the endpoint *object* from the EPID *parity* (xhci_epid_to_usbep()),
and never checks that the two agree.

A guest can therefore configure an endpoint context whose EP_TYPE says IN at
an even (OUT) EPID -- e.g. the usb-uas command pipe -- post an IN Transfer
TRB and ring the doorbell.  The resulting IN packet is delivered to an OUT
endpoint handler.  A device model whose handler copies a local buffer to the
guest as its first action then discloses uninitialized host (QEMU process)
stack to the guest; with usb-uas this leaks a live image pointer and defeats
QEMU's ASLR.  hw/usb/dev-uas.c (uas_iu) and hw/usb/dev-mtp.c (container) are
both reachable this way, and any future device with the same shape would be
too.

Fix it once in the USB core, where every HCD's transfer converges:
usb_handle_packet() already has the packet and its endpoint object in hand,
so reject a non-control transfer whose pid does not match the endpoint
direction (as usb_ep_get() assigned it).  This closes the class for every
HCD and every device rather than per-sink.  The check is a no-op for all
other HCDs, which fetch the endpoint with the very pid they then transfer
(ehci/uhci/ohci/dwc2/xen-usb), so ep->pid == p->pid always holds there; only
the xHCI mismatch is rejected, reported as a guest error and stalled rather
than aborting QEMU.

Cc: qemu-stable@nongnu.org
Reported-by: Octane Security (https://octane.security)
Fixes: CVE-2026-144984
Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/4192
Signed-off-by: Shubham Antil <shubham@octane.security>
[PMM: Cut an excessively verbose comment down to size]
Reviewed-by: Peter Maydell <peter.maydell@linaro.org>
Signed-off-by: Peter Maydell <peter.maydell@linaro.org>
Reviewed-by: Thomas Huth <thuth@redhat.com>
Message-ID: <20261204145121.2291106-1-peter.maydell@linaro.org>
Signed-off-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
---
 hw/usb/core.c | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/hw/usb/core.c b/hw/usb/core.c
index 43653c26caea..ac71dd9decae 100644
--- a/hw/usb/core.c
+++ b/hw/usb/core.c
@@ -439,6 +439,21 @@ void usb_handle_packet(USBDevice *dev, USBPacket *p)
     assert(dev->state == USB_STATE_DEFAULT);
     usb_packet_check_state(p, USB_PACKET_SETUP);
 
+    /*
+     * A non-control endpoint is unidirectional, so a data transfer
+     * must match the direction of the endpoint object it targets. For
+     * some host controllers this mismatch is impossible, but for xHCI
+     * in particular it can happen.
+     */
+    if (p->ep->nr != 0 && p->ep->pid != p->pid) {
+        qemu_log_mask(LOG_GUEST_ERROR,
+                      "usb: %s token delivered to ep #%d which is %s\n",
+                      p->pid == USB_TOKEN_IN ? "IN" : "OUT", p->ep->nr,
+                      p->ep->pid == USB_TOKEN_IN ? "IN-only" : "OUT-only");
+        p->status = USB_RET_STALL;
+        return;
+    }
+
     /* Submitting a new packet clears halt */
     if (p->ep->halted) {
         assert(QTAILQ_EMPTY(&p->ep->queue));
-- 
2.55.0


