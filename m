Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D75B6606A31A
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 05:39:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=coqR6h8r
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYGZi-0007s9-Fa; Tue, 01 Dec 2026 00:38:46 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <manos.pitsidianakis@linaro.org>)
 id 1xYGZe-0007rN-Lq
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 00:38:42 -0500
Received: from mail-wm1-x335.google.com ([2a00:1450:4864:20::335])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <manos.pitsidianakis@linaro.org>)
 id 1xYGZc-0002hv-U7
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 00:38:42 -0500
Received: by mail-wm1-x335.google.com with SMTP id
 5b1f17b1804b1-4a207b02a2cso80840995e9.1
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 21:38:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796103519; x=1796708319; darn=nongnu.org;
 h=cc:to:message-id:content-transfer-encoding:content-type
 :mime-version:subject:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=1U18c53L+yFbuNyabxTbQSJuLAwqzGlZuABZUZ6Eq2w=;
 b=coqR6h8rI/ZxJK6XyY286lm62y4AyecCepdDEwYyZRWO5XOQ5hfceU4c6yDvFEUKyR
 SvmGg14YFRETO/dYTF2/AlRH2TOV+Eg9Bnomxm7Ck2OiiOEEf1Cel1tlyfD1Dcoj6P+N
 97AByW9JJ0fnoJEcgN6kADOxVc11cXjmRZJPvhjjbE6ARFDbkw+Ta+ow8zThTWQr5IPX
 EDCE6k97avsn81JvPhCIjsLIRdAcxssc6rMJB+U56MzbjBqLpJBATK0DNJUvqnttM1cY
 zaiHycskvVRrMynazdJWR7tblkJqXJtsdY8vtgMCWFqS+6PaPgCAtuAtsFX14EGyG++a
 sarg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796103519; x=1796708319;
 h=cc:to:message-id:content-transfer-encoding:content-type
 :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=1U18c53L+yFbuNyabxTbQSJuLAwqzGlZuABZUZ6Eq2w=;
 b=ch1GslfP1HVSZfD1W/4ORywNVafOUzE/nBR7/lJPy/yK7ykPpw8Wgv1tlqcdxAzUu0
 buMpesOjDUAOCRpB0Ey4dSevXzyYr6m9UxHH2VJIlp93vZvUIOb5vEc/PCm4grIYym4X
 5UYeMbL4nKPAZiUVqvwhgAC6uOmwv6X90SpAo5Y4vosO5XkGTVGSAtQbJPIOsi4msF8Z
 bV+s0iZhwZUb9hDFM4/Z5HLMV5gFtq1nyZy5RwAk7g/o1+/Pw8YkMvwED2ELH/kn+jsZ
 P2ie313FrFF46lmiF5yFGsn9noigCJCkW6KFonEsRT55zKIK+qkuKt/YNjB5nz1b/4Ji
 YsRA==
X-Gm-Message-State: APuU4Z8eZ004MdiPHcI3LmVwGo6kZNuMD/LsJpgas85LLkhkb03zjmTq
 gCkOgoIZCXc3WDhECvCAg6CORsfxv5ZFULeK8r3xHhGEu29FEIYltsZdTAVbofzeHhc=
X-Gm-Gg: AZFdTZfIa+txUNp+beBCWV96fufHSvER6b6NilW3ybEDnu7SqNfG1mqy1gBukS14bXA
 vBDhcCBH7ez1Kd+b7vLDwE0UnBRs2XYIuKuR3nCaG6MecrfQjCh+16o//yTH5P1D3+63o8h7EMz
 1ibwHRSvo/sQKCLa44EPsrmTRnjxE5zueVfONfrs/KvWFdpdUXdf3HxYJ35vsdmI2p1+rFdxd/l
 +Tcq7/dsXj8M0lC5eVAVUmYB/3hNITwAHNdry3sUIlEGr6QJTLPpOWK789DME9FLdcp9qVmhYPc
 ZfRXrdDyvIjk+rnZMqhsg08TNCx2HRcub5nAtCuJbawJl7W4kQMxSo38ttk7MEhfAljB9APNoDN
 6A3d8bZlpymhgcp4MqSPeBOFxyKJtW3wnLtG9YuHpTeJukcb11qF7z1gJahwxvXtrPQkq4dggTF
 g9QjxgMXj1Kx6WJmcHlfbbA+QRtuqsBjsNSUEC4UVs6/YjU4RitUCyvjAE4AVKh9T9RV9XGcHNs
 nyUiketmYZroyMC5PwV25UDjHQ6ej4Kfk1a44yUo4plAzFxwTl3xGzJD660/g9Mb8E030F5Apn/
 5HexXbsmXSDhD7IIpdCmr5qMGJCad2/vYnBO6Pf3HPRzxNGGsW3ygkkTulTlWB4ttlAb+G+d2QM
 fTIJm5cg/fUyv/UOd7IkH2IBTwPVmCswx3Rf1suydKvofmMp23qVXA9IRhuPBmqmLiMDmb2KDfO
 CElOCPpFrOq65ItTdiE9a08GS5Hj8K4R/QlzzgPZnL+kVSTvtg4w==
X-Received: by 2002:a05:600c:4f4c:b0:4bb:8503:69f4 with SMTP id
 5b1f17b1804b1-4bb888097a2mr867541645e9.5.1796103518768; 
 Mon, 30 Nov 2026 21:38:38 -0800 (PST)
Received: from ava.lan (athedsl-4431069.home.otenet.gr. [79.129.140.205])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bb853a9687sm1100646655e9.10.2026.11.30.21.38.38
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 21:38:38 -0800 (PST)
From: Manos Pitsidianakis <manos.pitsidianakis@linaro.org>
Date: Tue, 01 Dec 2026 07:38:31 +0200
Subject: [PATCH v2] virtio-console: skip NUL terminator in port name
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261201-fix-virtio-console-port-name-v2-1-22315d496483@linaro.org>
X-B4-Tracking: v=1; b=H4sIAFddDmsC/42NQQ6CMBBFr0K6dkxbEMGV9zAsCg4wCXbIlDQa0
 rtbOYHL9/Lz/q4CCmFQt2JXgpECsc9gT4UaZucnBHpmVlbb2phSw0hviCQbMQzsAy8IK8sG3r0
 QStvjtbxUVutW5cQqmPdH/tFlnilsLJ/jLZqf/TMcDRhoXdWMTe2wH+r7Qt4Jn1km1aWUvq6nC
 WDJAAAA
X-Change-ID: 20261130-fix-virtio-console-port-name-32be73542009
To: qemu-devel@nongnu.org
Cc: qemu-stable@nongnu.org, Laurent Vivier <lvivier@redhat.com>, 
 Amit Shah <amit@kernel.org>, "Michael S. Tsirkin" <mst@redhat.com>, 
 =?utf-8?q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>, 
 Manos Pitsidianakis <manos.pitsidianakis@linaro.org>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1888;
 i=manos.pitsidianakis@linaro.org; h=from:subject:message-id;
 bh=dTDn4Mz9yIxitiJZoSnPrX+yXvEM6/1lKhTmZfuuKdQ=;
 b=LS0tLS1CRUdJTiBQR1AgTUVTU0FHRS0tLS0tCgpvd0VCYlFLUy9aQU5Bd0FLQVhjcHgzQi9mZ
 25RQWNzbVlnQnJEbDFkazQ1WXY2Qjh5Y3dPWUY4eGkrTzU3SFV3CnZQS1BndHFHeWZZTHRtWjds
 WUtKQWpNRUFBRUtBQjBXSVFUTVhCdE9SS0JXODRkd0hSQjNLY2R3ZjM0SjBBVUMKYXc1ZFhRQUt
 DUkIzS2Nkd2YzNEowTXZIRC80Z05oZkdHRVpvYkh0VUw5d1VzbC9XS2NMOGo0VWh1U1VVWGhhZQ
 ppNFpSY00rLzk3R3JNZmZPenNKL3dmck4xSjlpM3Q5cUt3a3ZqOCtQbWhScDdScGdmTXRkRDhtM
 VAwYlAveDgxClpLbG90UzR2THM3dWdWMHA4V3lMT3RROW1BMWxaVkpWVGFpTmZlT0Z5eEpTRExh
 eEdFaUVwOWtVNWZxNzJ2ek4KVEQ0S1NLeWRLSzlka09naUhwaWZkb2xEVTJRUFgzSUxHQzlSZ1k
 xbzY1b3RtUmM1T1pBbENCZ0NwQjlqREUzQQpQY21qNjJ5WUZGQUxMU2d0NUJFdmx1bDVZRE10NU
 xxS1k3YWtRaHh6c2tGV1hBNTlZSTVrOWtEVU1HcWtxT2FGCi9Ca3hIZG5WM2lrckJFSjlpdjFJa
 GZVc0pUY0QwMHpRRFAxVkVPNEM1Z1N1VThXQmhhb0JSWk5EaEozaHg3cEwKaTZnVFRobGV5NGRk
 SnJ0OUlibTNXMlBia2JZSzI4MXNmR3hXZXR0dEZaNStTbHU3alg3K2ZPbFZCNWVpdlI5eQpPQ0d
 WcnBmZ29hRlVhTDRIWi8raHVCNVc4Mm8xc3BvVkxlRUVjL3pBSndGSHdjemVRTGVkZ0hNZENDWT
 dWMnBJClZUenZCN093MWdyQ0VpVXA3Zy8vTmJWNlk4SkljZjF5M2FqakM3WWo4RC9oNm5OWndJW
 WMxaXNOQk9hRkE4YVgKTnFQNEZuV2R2V1BJcFRGenJPMFlkaVI1aDBnb044QjhWaWJZLytzTXZ6
 eEVqdU5mdHVLY2NmY2xXV29ZWFl2MwpIWE1VYk44VUJ0RzdVN3FpODZjUkttcmVsQWlHNkpoRml
 OM3Q0R2Y4aUlyN0NzUGU2ekFRNkZYUDN5cDdJQmM4Ck1VR0hFQT09Cj1pNmNQCi0tLS0tRU5EIF
 BHUCBNRVNTQUdFLS0tLS0K
X-Developer-Key: i=manos.pitsidianakis@linaro.org; a=openpgp;
 fpr=7C721DF9DB3CC7182311C0BF68BC211D47B421E1
Received-SPF: pass client-ip=2a00:1450:4864:20::335;
 envelope-from=manos.pitsidianakis@linaro.org; helo=mail-wm1-x335.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VIRTIO 1.4 spec says:

   VIRTIO_CONSOLE_PORT_NAME (7)

      Sent by the device to give a tag to the port. This control command
      is immediately followed by the UTF-8 name of the port for
      identification within the guest (without a NUL terminator).

  -  Section 5.3.6.2 Multiport Device Operation

Fixes: 160600fd137a ("virtio-serial-bus: Add a port 'name' property for port discovery in guests")
Reviewed-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
Signed-off-by: Manos Pitsidianakis <manos.pitsidianakis@linaro.org>
---
Changes in v2:
- Added r-b by Philmd
- Link to v1: https://lore.kernel.org/qemu-devel/20261130-fix-virtio-console-port-name-v1-1-9a48f86aebc6@linaro.org
---
 hw/char/virtio-serial-bus.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/hw/char/virtio-serial-bus.c b/hw/char/virtio-serial-bus.c
index 7fe90571249f1cbdb9a9d095f041d4e048ea506e..cfc48fc1d4ab625b60a59ed840f2f0eb0bd47629 100644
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

---
base-commit: 9cda597a1a3903d090e8e55e23f5b8a859da88ab
change-id: 20261130-fix-virtio-console-port-name-32be73542009

Best regards,
-- 
Manos Pitsidianakis <manos.pitsidianakis@linaro.org>


