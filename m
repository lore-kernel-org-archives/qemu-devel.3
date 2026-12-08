Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5AE9606A31D
	for <qemu-devel@archiver.kernel.org>; Tue,  8 Dec 2026 21:19:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EWBAkzJ8;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ox5W2poF
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xb2ae-0000Y8-LO; Tue, 08 Dec 2026 16:19:12 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xb2ab-0000Xb-M5
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 16:19:09 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xb2aZ-00028y-Qk
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 16:19:09 -0500
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B8KkCwb3255875
 for <qemu-devel@nongnu.org>; Tue, 8 Dec 2026 21:19:06 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 Umy+WDhDlzRXQ9MQXKiasRWyf24qgvGn32dFZuuDphM=; b=EWBAkzJ8DawVrX5K
 OA4d7oXSTTgbkB8ZStFQQs/g0e7Z1jHzsfjGiS1RrLVbV6EfAImrsZHz8WnDhoSA
 FRGJSd/Ycra8RT1JgxG2WXY2/9i5IBH86q4L+AMTrjrtpRlPwdq/SAbGGZE1JD2H
 umjVD9LN5ZopNboyyFP4mHgBpcPseOhERWwRTHNnalZ52QAZDtHcE78kOtOopPVO
 syl/uaDkYA2XUFQxS6CRd0Noyoo1Eby4vJ2hirSKTBXSNGp+h9Yq2l8THfFzyWQo
 E3gpFtBF19Rri+YB2bokPaMBPsyNqDXeY3Db5Hs5wWfCjX6Die7lKe5eCvRN6vRt
 i4/Utw==
Received: from mail-vs1-f72.google.com (mail-vs1-f72.google.com
 [209.85.217.72])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jedfpb4q2-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Tue, 08 Dec 2026 21:19:06 +0000 (GMT)
Received: by mail-vs1-f72.google.com with SMTP id
 ada2fe7eead31-7d2ef6a9f18so156822137.2
 for <qemu-devel@nongnu.org>; Tue, 08 Dec 2026 13:19:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796764745; x=1797369545; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Umy+WDhDlzRXQ9MQXKiasRWyf24qgvGn32dFZuuDphM=;
 b=Ox5W2poFrwv+PlYMGzAkpZ+3PQV9jiBETLargIo8s6nzYyTYsQ+38O+F1cMYi2BzCm
 oWUf96vO/GN/wMVtmMk+J+6z+YvtG9K/U9wKVmzGfspHHgDiBkla3R2PA7FG8JcSXpbD
 I0NiIc/oQN2QBoUqL+ELZZu4KYMINlS2L54COnZwvIvttAAnlWngBWdGXK6AbsfAGBV2
 DYvHJpixekWoSxwkY2Wt6XG4BKXxH/QtnpcphBAmVbPkXO/0N3eALJn6HdYl+UabLi32
 AGE+Kjv/yGNK+R3R5FfZ9CQKJ7XZqHO96zrkME2wgjlnJMx8Whwj8K0eK97KU0F5G5kF
 vxIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796764745; x=1797369545;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=Umy+WDhDlzRXQ9MQXKiasRWyf24qgvGn32dFZuuDphM=;
 b=EMZZBxkBgaHkPBcNl6KYmLmFV0yZjMwzPKONkun8EH550OQ285L4DU7oBVP+D8l8G9
 DH+02KdtFjS/NCQKzxU7zudfPbK79IHS5pMuzjGTqJjj/CBg72zPLQgwCX9+HEOj9O6x
 nhdXT/NJayReeOtdrEjB0x/lLKswsLH+WSIz8BQrjMJE/v52mOPU6899vDl9AhP5aeIs
 EKjPtlofJvW9NNUWRewEh8Z4TTCok7gtKTczSLI21XtcEzDqrDddaEbOWblG+PlKsmKt
 3BgcD6AHbYuC+FwVwiJWQ3sccGUDCOnhec+mzRkzc3YJypVrxH5fLVivMFEtE9Fl+7Hj
 YvSQ==
X-Gm-Message-State: AB4q+uHT4mXsU33Er/bUnjJrGcqkugKAsPIBFPYDRSFqMPXZoD1aZ6J5
 kUkuud+mN87zD6HcA5vuVMwihCKjhx4J47e4fSTs+vatOHQY5mAanpzMbdMa9wrlAY/8lezjFTo
 x0+uZCFeHwtVTGI0BchxDDZaICLGukKYTan338csP12WzzC/BpFF2sWspp4nZHagMfbcB
X-Gm-Gg: AZFdTZeTS4oHkTxP4eYrhgtbICn8cf192TOpd3ryTfKjFdO+1UXP0g6gcuyuu737Xak
 2r1a8qjFIy6DlffkZIfXGJwz6gybRdwFMUfkSqgzYpbHJg2EmEe9drKx7tIkB9t4nX1WmczuqSn
 VXN2DWpUBrI8A4p+3A+E5yTffD4Upqy4HjtTRgtOXqsAxubnrJuXKQ/Jxtuwaiao9rHNWCRYC1S
 gnayXVljl+0vWMHIDI/MLKtzpMaQ1sCaX7dGIVs+dYwKSxqDqIrN5hEm+Z8mBkMNB6Cb9rtTuxw
 l4HB3rl/R/0RYr1qNEpnjC2Q6b+uMbz0Cmc3DnUPXv4t4r96ckgf7Z6fYiy19SVvFNQkqbd12FX
 4/gYJS4Z4jjkZhXOC2IgDSb5FcPaPoE49y6tb8Jbgj9jXfT86amyEShyYlVSW2qHjyJGY2CM/1+
 XsJb9U8RdY9QW4NQ==
X-Received: by 2002:a05:6102:2d0e:b0:7d2:c903:515d with SMTP id
 ada2fe7eead31-7db48eaebd3mr408931137.7.1796764744933; 
 Tue, 08 Dec 2026 13:19:04 -0800 (PST)
X-Received: by 2002:a05:6102:2d0e:b0:7d2:c903:515d with SMTP id
 ada2fe7eead31-7db48eaebd3mr408929137.7.1796764744450; 
 Tue, 08 Dec 2026 13:19:04 -0800 (PST)
Received: from localhost.localdomain (pmd666.hd.free.fr. [82.67.153.177])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e02885b26bsm1347888f8f.28.2026.12.08.13.19.02
 for <qemu-devel@nongnu.org>
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Tue, 08 Dec 2026 13:19:03 -0800 (PST)
From: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
To: qemu-devel@nongnu.org
Subject: [PULL v2 10/10] usb-host: Reset device state before updating endpoints
Date: Tue,  8 Dec 2026 22:18:55 +0100
Message-ID: <20261208211855.95377-2-philmd@oss.qualcomm.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261208211855.95377-1-philmd@oss.qualcomm.com>
References: <20261208211855.95377-1-philmd@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA3NyBTYWx0ZWRfXwiR2sSHm8A9y
 PfH/aqJbGmc2zohbFGjyGOFtRop6rioW0Ser7Mx8PSYJ6z2Vf5lBfH9WAG3kyqTuyoArslJaWZX
 v09H/Y/u+kaJMWEJZ+gkOE3sowbU8FE=
X-Proofpoint-GUID: ELuERjDLLeww_ayMMZxJ4gJ39VICIkYE
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA3NyBTYWx0ZWRfX7KhznJ8igVUR
 Onp7r56E5oYxv6H2fcTsE50I3gDNiOu9Xqd/h/cnw6/dkIk/YBRclseSoEeU3lrYCMBgc4/Ql/a
 tzge+TmoOEBa7KbsH49JDepGHi60AZscxoiyagIa7YjTJTmBabEYLPU18eIo+tu12PVzNak+mlR
 MPeC92cI9VHxRdpsMhLrgSSfdqHP9UBfg/oXrr2TOCdSjEVHOA+HGwBIYzbWBy4hzmMjnc2aR7s
 5bfXSSsrtH4K0sAiqg3VUTYgQrI9If2AYQb05zHUYQ9VpMSMw85KDAqYkIPK67tPCe+R56ehTIP
 EkITYiCpc7revciEOl+NPnb+jC5hS2sPyE/i6salqD1KGZK86I3Ta37MU4Yldj89rQ3hn8MuFjT
 Nwp3Nfy4klufuCskfSaDwjeUB85Fb+/fVXwT6Qcge4hExLN4ZEnTviXioONLI7ekJee0oDNzV8B
 Et0+6xdMbbzXAnI3CEw==
X-Proofpoint-ORIG-GUID: ELuERjDLLeww_ayMMZxJ4gJ39VICIkYE
X-Authority-Analysis: v=2.4 cv=CLG/zhrD c=1 sm=1 tr=0 ts=6b18744a cx=c_pps
 a=DUEm7b3gzWu7BqY5nP7+9g==:117 a=nz36NW0qrpeEijYxj/H2Ew==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=p0WdMEafAAAA:8 a=QyXUC8HyAAAA:8 a=69wJf7TsAAAA:8 a=EUspDBNiAAAA:8
 a=pH3Zi5EkND_s5TQH1igA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=-aSRE8QhW-JAV6biHavz:22 a=Fg1AiH1G6rFz08G2ETeA:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_04,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 lowpriorityscore=0 bulkscore=0 adultscore=0 suspectscore=0
 impostorscore=0 spamscore=0 malwarescore=0 priorityscore=1501 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080077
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

From: Dongwon Kim <dongwon.kim@intel.com>

Closing a usb-host device does not clear the udev altsetting,
ninterfaces or configuration. On the next open, endpoint parsing
can use that stale state against the new device's descriptors.

Clear the state in usb_host_open(), before usb_host_ep_update().
Open rather than detach: it guarantees a clean state from the start.
Share the helper with interface claiming so both paths clear the
same state.

Cc: qemu-stable@nongnu.org
Resolves: https://gitlab.com/qemu-project/qemu/-/issues/3189
Suggested-by: Junjie Cao <junjie.cao@linux.dev>
Signed-off-by: Dongwon Kim <dongwon.kim@intel.com>
Fixes: 2b2325ff6491 ("use libusb for usb-host")
Reviewed-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
Message-ID: <20261207192319.624602-1-dongwon.kim@intel.com>
[PMD: Slightly reworded description]
Signed-off-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
---
 hw/usb/host-libusb.c | 18 +++++++++++++-----
 1 file changed, 13 insertions(+), 5 deletions(-)

diff --git a/hw/usb/host-libusb.c b/hw/usb/host-libusb.c
index 9c4980995a46..845510d0009c 100644
--- a/hw/usb/host-libusb.c
+++ b/hw/usb/host-libusb.c
@@ -954,6 +954,17 @@ static void usb_host_ep_update(USBHostDevice *s)
     }
 }
 
+static void usb_host_reset_state(USBDevice *udev)
+{
+    int i;
+
+    for (i = 0; i < USB_MAX_INTERFACES; i++) {
+        udev->altsetting[i] = 0;
+    }
+    udev->ninterfaces = 0;
+    udev->configuration = 0;
+}
+
 static int usb_host_open(USBHostDevice *s, libusb_device *dev, int hostfd)
 {
     USBDevice *udev = USB_DEVICE(s);
@@ -1005,6 +1016,7 @@ static int usb_host_open(USBHostDevice *s, libusb_device *dev, int hostfd)
     libusb_get_device_descriptor(dev, &s->ddesc);
     usb_host_get_port(s->dev, s->port, sizeof(s->port));
 
+    usb_host_reset_state(udev);
     usb_ep_init(udev);
     usb_host_ep_update(s);
 
@@ -1363,11 +1375,7 @@ static int usb_host_claim_interfaces(USBHostDevice *s, int configuration)
     g_autoptr(libusb_config_descriptor) conf = NULL;
     int rc, i, claimed;
 
-    for (i = 0; i < USB_MAX_INTERFACES; i++) {
-        udev->altsetting[i] = 0;
-    }
-    udev->ninterfaces   = 0;
-    udev->configuration = 0;
+    usb_host_reset_state(udev);
 
     usb_host_detach_kernel(s);
 
-- 
2.55.0


