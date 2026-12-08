Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F678606A33B
	for <qemu-devel@archiver.kernel.org>; Tue,  8 Dec 2026 18:36:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nNDArKl8;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RdPuNZOk
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xb037-0000G4-G2; Tue, 08 Dec 2026 13:36:25 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xb036-0000Fc-E7
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 13:36:24 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xb034-0004Jp-Rh
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 13:36:24 -0500
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B8I8QGk3500949
 for <qemu-devel@nongnu.org>; Tue, 8 Dec 2026 18:36:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 SmInId9f78XYsE3+MXFlOxVZi7Swvpee/Ds/XU12NxI=; b=nNDArKl8mBx//lkp
 Gl18gc1C0se9P2akdf/HcIalnU7tIhjT5tCG09oyvaO8wxMvynf5URUB5SzxeKPx
 gCakH0xRLWS4nxAiaDAslVhsFi0wDeRZI1LnUqUiz3j56FfpmH63HdXiKWVvj4lW
 h9fAIgDK9y0Ilb1vjm4pNB3qFv69IJYNeRik9OnD23ZKjDrQFTNDiiKpAt/elEzb
 cE8xBfy7LybtOlbmBJ/b62gIvNA17OqsKkjCGdYuivkWAqZWDD7aN2075Ly4CurM
 OfmXfEtX5pYV3JXlPg9Mh/tuavfqVmQ9YoRdr92ywl+xYUOr8+wUNTqIdfspNMzg
 2B8DRg==
Received: from mail-vs1-f70.google.com (mail-vs1-f70.google.com
 [209.85.217.70])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4je4hcvpyd-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Tue, 08 Dec 2026 18:36:21 +0000 (GMT)
Received: by mail-vs1-f70.google.com with SMTP id
 ada2fe7eead31-7b206156cc6so52142137.1
 for <qemu-devel@nongnu.org>; Tue, 08 Dec 2026 10:36:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796754980; x=1797359780; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=SmInId9f78XYsE3+MXFlOxVZi7Swvpee/Ds/XU12NxI=;
 b=RdPuNZOktosShdqD3DeaQniH/sHjxkB6/IG33XvTPQ1bCHxnSZm5P9IVZkScG/u0W1
 XL+suXPec9hpgVAhD0J+m8UC1ZbH6zMen/+SjrokhpnOOHUaDPwX/KweFbaNyp70m1HD
 orrktbStc5YD8NsAmEzkAVy4Bogz7gCUmkciZQxNQXRg3YOfbJRuVdHEhW98mH26IPcc
 Nl0WLoflt7vhY4XOwPZekZbU3F+k18BuST0DgfiAL3wApCplqRQFITcISgofcnn4OZL/
 FZSOnU62eSum75DliGB62AwUDd6HamzAljagDGbYdJij1Wt8KHXEWqpZ86ThXmklwR91
 RB3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796754980; x=1797359780;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=SmInId9f78XYsE3+MXFlOxVZi7Swvpee/Ds/XU12NxI=;
 b=z0NQeqVJCEEFjKmfV+v18txxN1VgQrnHPp3wMlZBIhRdLNlu8cyvjfGyoH+lThyvJD
 D2SaILp/bXXaz0MzlcREm/1G5+Nv+u0qO7nF5S2WnZiSUV0xOPe0ozMs1ZE0n98OXLiO
 tAGsG/0BJxUSGxGDun5lS5dNWsLv8MNonl7ncZKxZOnGhIBL8vvDlxJMJOIjOYCvXPAz
 jT7ModMD/W13BMMPxB7goGtS0ffrbc5O8Ntzky2BpcmGGo9nnNvsJy6wgvOrGA9yFOWm
 sPy5d5H3knOoQGdXbPefdvm2CB2y2zOoMvYQ4DACjH+FBmspZnL+pzL88ffqUaho2OvM
 IDhA==
X-Gm-Message-State: AB4q+uE8QOd/bQ6FK3QKAxkqWM4bK+ijflrAlnRz9mqXUJRP2LuVWrhx
 of0nJjlGF7ld56LZj5sLI/SkUYIEi2px2OcvLUcq0nEHcqjtvQD5PKRAZXi8TOOzd0PpJMG//y7
 3sUV8mHM9fhBlixybhW1TkRWMcPB6AN9+ihUK5GJcgGC5g1hmY+9+HvMi5Itz4LJgmBZI
X-Gm-Gg: AZFdTZejR7RVpt2zx/erVzYR8wiNmvx0h9N/BeWcI1ynMhY9Q98ZPkO8SKeACUoCRMh
 n/eiYbUkaqMWXZ6g4XhrRcaIFXHCSwWfF8tatNGkOKoZOM7lnQ19Dc0m+5xoJGoWcqre9hwQFxy
 UEZIsu07/EDbqa8jLBXhWtWoVI4t8QSrU3HYIglI3XGLPPEooSvmNA6TwG5ql2/XLxGch8fi9jy
 M0m6gACNJYHPbLWQZ6TI/iAHW4wQThWoOjzIXDzh1sO0Eqja1jf6y/MRWK/ZiPygJqcHnLD9sCc
 zujxxqYfzvA60XpWmoDYalhbTZBvS53SNtV5+SJbWXW+BNykhXnp53oSFQIorBtlRmdUYvO7oUx
 j2CoU5oQFjHzRDwAOjoDQ46sLcso/cTcMZ9xYzGyO1XLjsFtcoBsWN3dFIiEiInEXnGGJURgonN
 O3/d11ESFM9tgLDA==
X-Received: by 2002:a05:6102:5488:b0:7db:2cf2:cf0b with SMTP id
 ada2fe7eead31-7db48fbe9f2mr13267137.29.1796754980359; 
 Tue, 08 Dec 2026 10:36:20 -0800 (PST)
X-Received: by 2002:a05:6102:5488:b0:7db:2cf2:cf0b with SMTP id
 ada2fe7eead31-7db48fbe9f2mr13232137.29.1796754979803; 
 Tue, 08 Dec 2026 10:36:19 -0800 (PST)
Received: from localhost.localdomain (pmd666.hd.free.fr. [82.67.153.177])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e023ca713dsm740085f8f.3.2026.12.08.10.36.17
 for <qemu-devel@nongnu.org>
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Tue, 08 Dec 2026 10:36:17 -0800 (PST)
From: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
To: qemu-devel@nongnu.org
Subject: [PULL 2/9] virtio-console: skip NUL terminator in port name
Date: Tue,  8 Dec 2026 19:35:56 +0100
Message-ID: <20261208183603.93556-3-philmd@oss.qualcomm.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261208183603.93556-1-philmd@oss.qualcomm.com>
References: <20261208183603.93556-1-philmd@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=VeFir1p9 c=1 sm=1 tr=0 ts=6b184e25 cx=c_pps
 a=N1BjEkVkxJi3uNfLdpvX3g==:117 a=nz36NW0qrpeEijYxj/H2Ew==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=KKAkSRfTAAAA:8 a=EUspDBNiAAAA:8 a=zoibMnYgRUaAB2l8q0QA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=crWF4MFLhNY0qMRaF8an:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-ORIG-GUID: VzWzrtYTzqfMf8VX6geHf7wVMdvKb9KR
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA2NyBTYWx0ZWRfX0pk7DbR+tTbl
 paRrCX+Ijo6fuUfbiBSEPJtmo7BkdUK0evzhlsQ1YtCgMqySVTv/mfvm2H54MP2h9nhIrjxuNF6
 lPvWsRBZo9mpUWGdAVenWCZMHqmWlmp81uQNuBCD/FS17X1N8zT2KZcVS1+2vU0Y8kmZmK3nj9t
 BmJy1VaFrxTvRfxCUTlMAJHSCSIg0Nm2aRtC+eQ6BP8lyFp1E9ar2o1aVoX2hElKG5SDQ7k9qRK
 HK/ckkGWitipDbLxgko4C4MoSXkAi4L93lFTz8NaBzLTwY24oL0yjDwGUsWNMp+pwbvZcrj1oeI
 zqSsNqOjErTpqLZxzT+qYfh7+kRIi1SAbuNr3m6Mow8rhkj4lHbC7CGkx3J700E9rKUB2iNZEgo
 e290K+oC+49BXFjts63kZ+1gg+ixpSA8Cz72HUz2BFrvofRvDwZ1uJzO5QpCbj5HTnO7cHe8pJG
 YuGbtFIe5N4Wrpmfm2g==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA2NyBTYWx0ZWRfX5Whh+070GgHb
 B0sORJ5YXVGq0rbQSiYv8TAyi4Q1NDcXVdGQa4kJl4ziOmGAh23uv04UYiMqiQg0Kzhike8lhrN
 iIcoEagBHeOM4qzC+spP6/8gmoLNM7w=
X-Proofpoint-GUID: VzWzrtYTzqfMf8VX6geHf7wVMdvKb9KR
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_03,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 impostorscore=0 suspectscore=0 malwarescore=0
 clxscore=1015 adultscore=0 lowpriorityscore=0 priorityscore=1501 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080067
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Manos Pitsidianakis <manos.pitsidianakis@linaro.org>

VIRTIO 1.4 spec says:

   VIRTIO_CONSOLE_PORT_NAME (7)

      Sent by the device to give a tag to the port. This control command
      is immediately followed by the UTF-8 name of the port for
      identification within the guest (without a NUL terminator).

  -  Section 5.3.6.2 Multiport Device Operation

Fixes: 160600fd137a ("virtio-serial-bus: Add a port 'name' property for port discovery in guests")
Reviewed-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
Signed-off-by: Manos Pitsidianakis <manos.pitsidianakis@linaro.org>
Message-ID: <20261201-fix-virtio-console-port-name-v2-1-22315d496483@linaro.org>
Signed-off-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
---
 hw/char/virtio-serial-bus.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/hw/char/virtio-serial-bus.c b/hw/char/virtio-serial-bus.c
index 7fe90571249f..cfc48fc1d4ab 100644
--- a/hw/char/virtio-serial-bus.c
+++ b/hw/char/virtio-serial-bus.c
@@ -473,12 +473,11 @@ static void handle_control_message(VirtIOSerial *vser,
             virtio_stw_p(vdev, &cpkt.event, VIRTIO_CONSOLE_PORT_NAME);
             virtio_stw_p(vdev, &cpkt.value, 1);
 
-            buffer_len = sizeof(cpkt) + strlen(port->name) + 1;
+            buffer_len = sizeof(cpkt) + strlen(port->name);
             buffer = g_malloc(buffer_len);
 
             memcpy(buffer, &cpkt, sizeof(cpkt));
             memcpy(buffer + sizeof(cpkt), port->name, strlen(port->name));
-            buffer[buffer_len - 1] = 0;
 
             send_control_msg(vser, buffer, buffer_len);
             g_free(buffer);
-- 
2.55.0


